From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mjolnir: 1.9.2 -> 1.12.1
Date: Sat, 05 Sep 2026 18:19:39 +0000
Message-ID: <560282.patch.6c1cf8bb4f83@nixpkgs.nixlore.dev>
In-Reply-To: <560282@nixpkgs.nixlore.dev>
References: <560282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560282/commits/6c1cf8bb4f832fbcfd27bd71cd1f62d7a6848f69
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mjolnir/001-disable-nsfwprotection.patch  | 322 ++++++++++++------
 pkgs/by-name/mj/mjolnir/package.nix           |  12 +-
 2 files changed, 231 insertions(+), 103 deletions(-)

diff --git a/pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch b/pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch
index 2566f65b1d1b..1ee429377583 100644
--- a/pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch
+++ b/pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch
@@ -1,9 +1,9 @@
 diff --git a/src/protections/NsfwProtection.ts b/src/protections/NsfwProtection.ts
 deleted file mode 100644
-index a6f45b2..0000000
+index 54b6e8f..0000000
 --- a/src/protections/NsfwProtection.ts
 +++ /dev/null
-@@ -1,115 +0,0 @@
+@@ -1,118 +0,0 @@
 -/*
 -Copyright 2024 The Matrix.org Foundation C.I.C.
 -
@@ -25,6 +25,7 @@ index a6f45b2..0000000
 -import * as nsfw from "nsfwjs";
 -import { LogLevel, LogService } from "@vector-im/matrix-bot-sdk";
 -import { node } from "@tensorflow/tfjs-node";
+-import { getMXCsInMessage } from "../utils";
 -
 -export class NsfwProtection extends Protection {
 -    settings = {};
@@ -51,76 +52,78 @@ index a6f45b2..0000000
 -    }
 -
 -    public async handleEvent(mjolnir: Mjolnir, roomId: string, event: any): Promise<any> {
--        if (event["type"] === "m.room.message") {
--            let content = JSON.stringify(event["content"]);
--            if (!content.toLowerCase().includes("mxc")) {
--                return;
--            }
--            // try and grab a human-readable alias for more helpful management room output
--            const maybeAlias = await mjolnir.client.getPublishedAlias(roomId);
--            const room = maybeAlias ? maybeAlias : roomId;
--
--            const mxcs = content.match(/(mxc?:\/\/[^\s'"]+)/gim);
--            if (!mxcs) {
--                //something's gone wrong with the regex
--                await mjolnir.managementRoomOutput.logMessage(
--                    LogLevel.ERROR,
--                    "NSFWProtection",
--                    `Unable to find any mxcs in  ${event["event_id"]} in ${room}`,
--                );
--                return;
--            }
+-        if (event.type !== "m.room.message" && event.type !== "m.sticker") {
+-            return;
+-        }
 -
--            // @ts-ignore - see null check immediately above
--            for (const mxc of mxcs) {
--                const image = await mjolnir.client.downloadContent(mxc);
+-        const mxcs = getMXCsInMessage(event.content);
+-        if (mxcs.length <= 0) {
+-            return; // nothing to do
+-        }
 -
--                let decodedImage;
--                try {
--                    decodedImage = await node.decodeImage(image.data, 3);
--                } catch (e) {
--                    LogService.error("NsfwProtection", `There was an error processing an image: ${e}`);
--                    continue;
--                }
+-        // try and grab a human-readable alias for more helpful management room output
+-        const maybeAlias = await mjolnir.client.getPublishedAlias(roomId);
+-        const room = maybeAlias ? maybeAlias : roomId;
+-
+-        // Skip classification if sensitivity is 0, as it's a waste of resources
+-        // We are using 0.0001 as a threshold to avoid floating point errors
+-        if (mjolnir.config.nsfwSensitivity <= 0.0001) {
+-            await this.redactEvent(mjolnir, roomId, event, room);
+-            return;
+-        }
+-
+-        for (const mxc of mxcs) {
+-            const image = await mjolnir.client.downloadContent(`mxc://${mxc.domain}/${mxc.mediaId}`);
+-
+-            let decodedImage;
+-            try {
+-                decodedImage = await node.decodeImage(image.data, 3);
+-            } catch (e) {
+-                LogService.error("NsfwProtection", `There was an error processing an image: ${e}`);
+-                continue;
+-            }
+-
+-            const predictions = await this.model.classify(decodedImage);
 -
--                const predictions = await this.model.classify(decodedImage);
--
--                for (const prediction of predictions) {
--                    if (["Hentai", "Porn"].includes(prediction["className"])) {
--                        if (prediction["probability"] > mjolnir.config.nsfwSensitivity) {
--                            try {
--                                await mjolnir.client.redactEvent(roomId, event["event_id"]);
--                            } catch (err) {
--                                await mjolnir.managementRoomOutput.logMessage(
--                                    LogLevel.ERROR,
--                                    "NSFWProtection",
--                                    `There was an error redacting ${event["event_id"]} in ${room}: ${err}`,
--                                );
--                            }
--                            let eventId = event["event_id"];
--                            let body = `Redacted an image in ${room} ${eventId}`;
--                            let formatted_body = `<details>
--                                                  <summary>Redacted an image in ${room}</summary>
--                                                  <pre>${eventId}</pre>  <pre>${room}</pre>
--                                                  </details>`;
--                            const msg = {
--                                msgtype: "m.notice",
--                                body: body,
--                                format: "org.matrix.custom.html",
--                                formatted_body: formatted_body,
--                            };
--                            await mjolnir.client.sendMessage(mjolnir.managementRoomId, msg);
--                            break;
--                        }
+-            for (const prediction of predictions) {
+-                if (["Hentai", "Porn"].includes(prediction["className"])) {
+-                    if (prediction["probability"] > mjolnir.config.nsfwSensitivity) {
+-                        await this.redactEvent(mjolnir, roomId, event, room);
+-                        break;
 -                    }
 -                }
--                decodedImage.dispose();
 -            }
+-            decodedImage.dispose();
 -        }
 -    }
+-
+-    private async redactEvent(mjolnir: Mjolnir, roomId: string, event: any, room: string): Promise<any> {
+-        try {
+-            await mjolnir.client.redactEvent(roomId, event["event_id"]);
+-        } catch (err) {
+-            await mjolnir.managementRoomOutput.logMessage(
+-                LogLevel.ERROR,
+-                "NSFWProtection",
+-                `There was an error redacting ${event["event_id"]} in ${room}: ${err}`,
+-            );
+-        }
+-        let eventId = event["event_id"];
+-        let body = `Redacted an image in ${room} ${eventId}`;
+-        let formatted_body = `<details>
+-                              <summary>Redacted an image in ${room}</summary>
+-                              <pre>${eventId}</pre>  <pre>${room}</pre>
+-                              </details>`;
+-        const msg = {
+-            msgtype: "m.notice",
+-            body: body,
+-            format: "org.matrix.custom.html",
+-            formatted_body: formatted_body,
+-        };
+-        await mjolnir.client.sendMessage(mjolnir.managementRoomId, msg);
+-    }
 -}
 diff --git a/src/protections/ProtectionManager.ts b/src/protections/ProtectionManager.ts
-index 485f05e..6ffb0d1 100644
+index bb29e40..8ec1635 100644
 --- a/src/protections/ProtectionManager.ts
 +++ b/src/protections/ProtectionManager.ts
 @@ -31,7 +31,6 @@ import { htmlEscape } from "../utils";
@@ -129,17 +132,17 @@ index 485f05e..6ffb0d1 100644
  import { LocalAbuseReports } from "./LocalAbuseReports";
 -import { NsfwProtection } from "./NsfwProtection";
  import { MentionSpam } from "./MentionSpam";
- 
- const PROTECTIONS: Protection[] = [
-@@ -44,7 +43,6 @@ const PROTECTIONS: Protection[] = [
+ import { MessageIsVideo } from "./MessageIsVideo";
+ import { FirstMessageIsLink } from "./FirstMessageIsLink";
+@@ -46,7 +45,6 @@ const PROTECTIONS: Protection[] = [
      new DetectFederationLag(),
      new JoinWaveShortCircuit(),
      new LocalAbuseReports(),
 -    new NsfwProtection(),
      new MentionSpam(),
- ];
- 
-@@ -106,9 +104,6 @@ export class ProtectionManager {
+     new MessageIsVideo(),
+     new FirstMessageIsLink(),
+@@ -110,9 +108,6 @@ export class ProtectionManager {
              protection.settings[key].setValue(value);
          }
          if (protection.enabled) {
@@ -151,31 +154,41 @@ index 485f05e..6ffb0d1 100644
              }
 diff --git a/test/integration/nsfwProtectionTest.ts b/test/integration/nsfwProtectionTest.ts
 deleted file mode 100644
-index ed215e0..0000000
+index c35b2e7..0000000
 --- a/test/integration/nsfwProtectionTest.ts
 +++ /dev/null
-@@ -1,89 +0,0 @@
+@@ -1,214 +0,0 @@
 -import { newTestUser } from "./clientHelper";
 -
--import { MatrixClient } from "@vector-im/matrix-bot-sdk";
+-import { MatrixClient, MXCUrl } from "@vector-im/matrix-bot-sdk";
 -import { getFirstReaction } from "./commands/commandUtils";
--import { strict as assert } from "assert";
+-import { equal } from "node:assert/strict";
 -import { readFileSync } from "fs";
+-import { ProtectionManager } from "../../src/protections/ProtectionManager";
 -
 -describe("Test: NSFW protection", function () {
--    let client: MatrixClient;
+-    let modClient: MatrixClient;
+-    let spammer: MatrixClient;
 -    let room: string;
 -    this.beforeEach(async function () {
--        client = await newTestUser(this.config.homeserverUrl, { name: { contains: "nsfw-protection" } });
--        await client.start();
+-        // verify mjolnir is admin
+-        const admin = await this.mjolnir.isSynapseAdmin();
+-        if (!admin) {
+-            throw new Error(`Mjolnir needs to be admin for this test.`);
+-        }
+-        modClient = await newTestUser(this.config.homeserverUrl, { name: { contains: "nsfw-protection-moderator" } });
+-        spammer = await newTestUser(this.config.homeserverUrl, { name: { contains: "nsfw-protection-spammer" } });
+-        await modClient.start();
 -        const mjolnirId = await this.mjolnir.client.getUserId();
--        room = await client.createRoom({ invite: [mjolnirId] });
--        await client.joinRoom(room);
--        await client.joinRoom(this.config.managementRoom);
--        await client.setUserPowerLevel(mjolnirId, room, 100);
+-        const spammerId = await spammer.getUserId();
+-        room = await modClient.createRoom({ invite: [mjolnirId, spammerId] });
+-        await spammer.joinRoom(room);
+-        await modClient.joinRoom(room);
+-        await modClient.joinRoom(this.config.managementRoom);
+-        await modClient.setUserPowerLevel(mjolnirId, room, 100);
 -    });
 -    this.afterEach(async function () {
--        await client.stop();
+-        await modClient.stop();
 -    });
 -
 -    function delay(ms: number) {
@@ -185,25 +198,63 @@ index ed215e0..0000000
 -    it("Nsfw protection doesn't redact sfw images", async function () {
 -        this.timeout(20000);
 -
--        await client.sendMessage(this.mjolnir.managementRoomId, {
+-        await modClient.sendMessage(this.mjolnir.managementRoomId, {
+-            msgtype: "m.text",
+-            body: `!mjolnir rooms add ${room}`,
+-        });
+-        await getFirstReaction(modClient, this.mjolnir.managementRoomId, "✅", async () => {
+-            return await modClient.sendMessage(this.mjolnir.managementRoomId, {
+-                msgtype: "m.text",
+-                body: `!mjolnir enable NsfwProtection`,
+-            });
+-        });
+-
+-        const data = readFileSync("test_tree.jpg");
+-        const mxc = await spammer.uploadContent(data, "image/png");
+-        let content = { msgtype: "m.image", body: "test.jpeg", url: mxc };
+-        let imageMessage = await spammer.sendMessage(room, content);
+-
+-        await delay(500);
+-        let processedImage = await spammer.getEvent(room, imageMessage);
+-        equal(Object.keys(processedImage.content).length, 3, "This event should not have been redacted");
+-    });
+-
+-    it("Nsfw protection redacts nsfw images", async function () {
+-        this.timeout(20000);
+-        // dial the sensitivity on the protection way up so that all images are flagged as NSFW
+-        this.mjolnir.config.nsfwSensitivity = 0.0;
+-
+-        await modClient.sendMessage(this.mjolnir.managementRoomId, {
 -            msgtype: "m.text",
 -            body: `!mjolnir rooms add ${room}`,
 -        });
--        await getFirstReaction(client, this.mjolnir.managementRoomId, "✅", async () => {
--            return await client.sendMessage(this.mjolnir.managementRoomId, {
+-        await getFirstReaction(modClient, this.mjolnir.managementRoomId, "✅", async () => {
+-            return await modClient.sendMessage(this.mjolnir.managementRoomId, {
 -                msgtype: "m.text",
 -                body: `!mjolnir enable NsfwProtection`,
 -            });
 -        });
 -
 -        const data = readFileSync("test_tree.jpg");
--        const mxc = await client.uploadContent(data, "image/png");
+-        const mxc = await spammer.uploadContent(data, "image/png");
 -        let content = { msgtype: "m.image", body: "test.jpeg", url: mxc };
--        let imageMessage = await client.sendMessage(room, content);
+-        let imageMessage = await spammer.sendMessage(room, content);
+-
+-        let formatted_body = `<img src=${mxc} />`;
+-        let htmlContent = {
+-            msgtype: "m.image",
+-            body: formatted_body,
+-            format: "org.matrix.custom.html",
+-            formatted_body: formatted_body,
+-        };
+-        let htmlMessage = await spammer.sendMessage(room, htmlContent);
 -
 -        await delay(500);
--        let processedImage = await client.getEvent(room, imageMessage);
--        assert.equal(Object.keys(processedImage.content).length, 3, "This event should not have been redacted");
+-        let processedImage = await modClient.getEvent(room, imageMessage);
+-        equal(Object.keys(processedImage.content).length, 0, "This event should have been redacted");
+-
+-        let processedHtml = await modClient.getEvent(room, htmlMessage);
+-        equal(Object.keys(processedHtml.content).length, 0, "This html image event should have been redacted");
 -    });
 -
 -    it("Nsfw protection redacts nsfw images", async function () {
@@ -211,21 +262,98 @@ index ed215e0..0000000
 -        // dial the sensitivity on the protection way up so that all images are flagged as NSFW
 -        this.mjolnir.config.nsfwSensitivity = 0.0;
 -
--        await client.sendMessage(this.mjolnir.managementRoomId, {
+-        await modClient.sendMessage(this.mjolnir.managementRoomId, {
+-            msgtype: "m.text",
+-            body: `!mjolnir rooms add ${room}`,
+-        });
+-        await getFirstReaction(modClient, this.mjolnir.managementRoomId, "✅", async () => {
+-            return await modClient.sendMessage(this.mjolnir.managementRoomId, {
+-                msgtype: "m.text",
+-                body: `!mjolnir enable NsfwProtection`,
+-            });
+-        });
+-
+-        const data = readFileSync("test_tree.jpg");
+-        const mxc = await spammer.uploadContent(data, "image/png");
+-        const mediaId = MXCUrl.parse(mxc).mediaId;
+-        let content = { msgtype: "m.image", body: "test.jpeg", url: mxc };
+-        let imageMessage = await spammer.sendMessage(room, content);
+-
+-        let formatted_body = `<img src=${mxc} />`;
+-        let htmlContent = {
+-            msgtype: "m.image",
+-            body: formatted_body,
+-            format: "org.matrix.custom.html",
+-            formatted_body: formatted_body,
+-        };
+-        let htmlMessage = await spammer.sendMessage(room, htmlContent);
+-
+-        await delay(500);
+-        let processedImage = await modClient.getEvent(room, imageMessage);
+-        equal(Object.keys(processedImage.content).length, 0, "This event should have been redacted");
+-
+-        let processedHtml = await modClient.getEvent(room, htmlMessage);
+-        equal(Object.keys(processedHtml.content).length, 0, "This html image event should have been redacted");
+-    });
+-
+-    it("Nsfw protection does not react messages without any MXCs", async function () {
+-        this.timeout(20000);
+-
+-        const protectionManager = this.mjolnir.protectionManager as ProtectionManager;
+-
+-        // Hack our way into the protection manager to determine if it has processed an event.
+-        let sentEventId: string;
+-        const handledEventPromise = new Promise<void>((resolve) => {
+-            const handleEvent = protectionManager["handleEvent"].bind(protectionManager);
+-            protectionManager["handleEvent"] = async (roomId, event) => {
+-                try {
+-                    return handleEvent(roomId, event);
+-                } finally {
+-                    if (sentEventId === event.event_id) {
+-                        resolve();
+-                    }
+-                }
+-            };
+-        });
+-
+-        await modClient.sendMessage(this.mjolnir.managementRoomId, {
+-            msgtype: "m.text",
+-            body: `!mjolnir rooms add ${room}`,
+-        });
+-
+-        await getFirstReaction(modClient, this.mjolnir.managementRoomId, "✅", async () => {
+-            return await modClient.sendMessage(this.mjolnir.managementRoomId, {
+-                msgtype: "m.text",
+-                body: `!mjolnir enable NsfwProtection`,
+-            });
+-        });
+-
+-        let content = { body: "This is just some text", msgtype: "m.text" };
+-        sentEventId = await spammer.sendMessage(room, content);
+-        await handledEventPromise;
+-        let processedEvent = await modClient.getEvent(room, sentEventId);
+-        equal(Object.keys(processedEvent.content).length, 2, "This event should not have been redacted");
+-    });
+-    it("Nsfw protection does not redact images from moderators", async function () {
+-        this.timeout(20000);
+-        // dial the sensitivity on the protection way up so that all images are flagged as NSFW
+-        this.mjolnir.config.nsfwSensitivity = 0.0;
+-
+-        await modClient.sendMessage(this.mjolnir.managementRoomId, {
 -            msgtype: "m.text",
 -            body: `!mjolnir rooms add ${room}`,
 -        });
--        await getFirstReaction(client, this.mjolnir.managementRoomId, "✅", async () => {
--            return await client.sendMessage(this.mjolnir.managementRoomId, {
+-        await getFirstReaction(modClient, this.mjolnir.managementRoomId, "✅", async () => {
+-            return await modClient.sendMessage(this.mjolnir.managementRoomId, {
 -                msgtype: "m.text",
 -                body: `!mjolnir enable NsfwProtection`,
 -            });
 -        });
 -
 -        const data = readFileSync("test_tree.jpg");
--        const mxc = await client.uploadContent(data, "image/png");
+-        const mxc = await modClient.uploadContent(data, "image/png");
 -        let content = { msgtype: "m.image", body: "test.jpeg", url: mxc };
--        let imageMessage = await client.sendMessage(room, content);
+-        let imageMessage = await modClient.sendMessage(room, content);
 -
 -        let formatted_body = `<img src=${mxc} />`;
 -        let htmlContent = {
@@ -234,13 +362,13 @@ index ed215e0..0000000
 -            format: "org.matrix.custom.html",
 -            formatted_body: formatted_body,
 -        };
--        let htmlMessage = await client.sendMessage(room, htmlContent);
+-        let htmlMessage = await modClient.sendMessage(room, htmlContent);
 -
 -        await delay(500);
--        let processedImage = await client.getEvent(room, imageMessage);
--        assert.equal(Object.keys(processedImage.content).length, 0, "This event should have been redacted");
+-        let processedImage = await modClient.getEvent(room, imageMessage);
+-        equal(Object.keys(processedImage.content).length, 3, "This event should not have been redacted");
 -
--        let processedHtml = await client.getEvent(room, htmlMessage);
--        assert.equal(Object.keys(processedHtml.content).length, 0, "This html image event should have been redacted");
+-        let processedHtml = await modClient.getEvent(room, htmlMessage);
+-        equal(Object.keys(processedHtml.content).length, 4, "This html image event should not have been redacted");
 -    });
 -});
diff --git a/pkgs/by-name/mj/mjolnir/package.nix b/pkgs/by-name/mj/mjolnir/package.nix
index 7f97fc48f1b0..cf25f0e8af5c 100644
--- a/pkgs/by-name/mj/mjolnir/package.nix
+++ b/pkgs/by-name/mj/mjolnir/package.nix
@@ -4,7 +4,7 @@
   yarnConfigHook,
   yarnBuildHook,
   yarnInstallHook,
-  nodejs,
+  nodejs_22,
   fetchFromGitHub,
   fetchYarnDeps,
   matrix-sdk-crypto-nodejs,
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mjolnir";
-  version = "1.9.2";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "mjolnir";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OxHnCMP6IP0EaAs4YQgmV04tq6IdAYmKQX8O9Q48CPk=";
+    hash = "sha256-PWPtp1KVOBNH7lu99Yy3hmj8wGOZe+YKjPq/SyO7oLM=";
   };
 
   patches = [
@@ -30,14 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-1V7ooONt9j+4hk/3w6Dsv/SdWwa1xsLk97EwhuPegNo=";
+    hash = "sha256-M4gsuzSxKOIDPL4J2HnveRDjviB0RPBmLVYBlTVz788=";
   };
 
   nativeBuildInputs = [
     yarnConfigHook
     yarnBuildHook
     yarnInstallHook
-    nodejs
+    nodejs_22
     makeWrapper
   ];
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf $out/lib/node_modules/mjolnir/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
     ln -s ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs $out/lib/node_modules/mjolnir/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
 
-    makeWrapper ${nodejs}/bin/node "$out/bin/mjolnir" \
+    makeWrapper ${nodejs_22}/bin/node "$out/bin/mjolnir" \
       --add-flags "$out/lib/node_modules/mjolnir/lib/index.js"
   '';
 
