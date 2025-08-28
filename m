From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/sshwifty: init test
Date: Thu, 28 Aug 2025 09:24:48 +0000
Message-ID: <437851.patch.3a6eb5b0e361@nixpkgs.nixlore.dev>
In-Reply-To: <437851@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851/commits/3a6eb5b0e361eb097bde5ef4e5d9abc74fa7f969
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/web-apps/sshwifty/default.nix     | 32 +++++++
 .../tests/web-apps/sshwifty/sshwifty-test.js  | 83 +++++++++++++++++++
 3 files changed, 116 insertions(+)
 create mode 100644 nixos/tests/web-apps/sshwifty/default.nix
 create mode 100644 nixos/tests/web-apps/sshwifty/sshwifty-test.js

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bca01159e1f7..70de75dc6355 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1373,6 +1373,7 @@ in
   sslh = handleTest ./sslh.nix { };
   ssh-agent-auth = runTest ./ssh-agent-auth.nix;
   ssh-audit = runTest ./ssh-audit.nix;
+  sshwifty = runTest ./web-apps/sshwifty/default.nix;
   sssd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
   stalwart-mail = runTest ./stalwart/stalwart-mail.nix;
diff --git a/nixos/tests/web-apps/sshwifty/default.nix b/nixos/tests/web-apps/sshwifty/default.nix
new file mode 100644
index 000000000000..ac6ac689de71
--- /dev/null
+++ b/nixos/tests/web-apps/sshwifty/default.nix
@@ -0,0 +1,32 @@
+{ lib, pkgs, ... }:
+{
+  name = "sshwifty";
+
+  nodes.machine =
+    { ... }:
+    {
+      services.sshwifty = {
+        enable = true;
+        sharedKeyFile = pkgs.writeText "sharedkey" "rpz2E4QI6uPMLr";
+        settings = {
+          HostName = "localhost";
+          Servers = [
+            {
+              ListenInterface = "::1";
+              ListenPort = 80;
+              ServerMessage = "NixOS test";
+            }
+          ];
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("sshwifty.service")
+    machine.wait_for_open_port(80)
+    machine.wait_until_succeeds("curl --fail -6 http://localhost/", timeout=60)
+    machine.wait_until_succeeds("${lib.getExe pkgs.nodejs} ${./sshwifty-test.js}", timeout=60)
+  '';
+
+  meta.maintainers = [ lib.maintainers.ungeskriptet ];
+}
diff --git a/nixos/tests/web-apps/sshwifty/sshwifty-test.js b/nixos/tests/web-apps/sshwifty/sshwifty-test.js
new file mode 100644
index 000000000000..0236ed215897
--- /dev/null
+++ b/nixos/tests/web-apps/sshwifty/sshwifty-test.js
@@ -0,0 +1,83 @@
+#!/usr/bin/env node
+/* Based on ui/app.js from Sshwifty. */
+const { subtle } = require('node:crypto')
+const sshwiftyURL = 'http://localhost/sshwifty/socket/verify'
+const sharedKey = 'rpz2E4QI6uPMLr'
+const serverMessage = 'NixOS test'
+
+async function hmac512(secret, data) {
+  const key = await subtle.importKey(
+    'raw',
+    secret,
+    { name: 'HMAC', hash: { name: 'SHA-512' } },
+    false,
+    ['sign', 'verify'],
+  )
+  return subtle.sign(key.algorithm, key, data)
+}
+
+async function getSocketAuthKey(privateKey) {
+  const enc = new TextEncoder(),
+    rTime = Number(Math.trunc(Date.now() / 100000))
+  return new Uint8Array(
+    await hmac512(enc.encode(privateKey), enc.encode(rTime)),
+  ).slice(0, 32)
+}
+
+async function requestAuth(privateKey) {
+  const authKey = await getSocketAuthKey(privateKey)
+  const h = await fetch(sshwiftyURL, {
+    headers: { 'X-Key': btoa(String.fromCharCode.apply(null, authKey)) },
+  })
+  const serverDate = h.headers.get('Date')
+  return {
+    result: h.status,
+    date: serverDate ? new Date(serverDate) : null,
+    text: await h.text(),
+  }
+}
+
+async function tryInitialAuth() {
+  try {
+    const result = await requestAuth(sharedKey)
+    if (result.date) {
+      const serverRespondTime = result.date,
+        serverRespondTimestamp = serverRespondTime.getTime(),
+        clientCurrent = new Date(),
+        clientTimestamp = clientCurrent.getTime(),
+        timeDiff = Math.abs(serverRespondTimestamp - clientTimestamp)
+      if (timeDiff > 30000) {
+        console.log('Time difference between client and server too big.')
+        process.exit(1)
+      }
+    }
+    switch (result.result) {
+      case 200:
+        if (result.text.includes(serverMessage)) {
+          console.log('All good.')
+          process.exit()
+        } else {
+          console.log('Server message not found')
+          process.exit(1)
+        }
+        break
+      case 403:
+        console.log('We need auth.')
+        process.exit(1)
+        break
+      case 0:
+        console.log('Timeout?')
+        process.exit(1)
+        break
+      default:
+        console.log('wghat')
+        process.exit(1)
+    }
+  } catch {
+    console.log('Something went horribly wrong, ouch.')
+    process.exit(1)
+  }
+}
+
+console.log('Testing Sshwifty')
+tryInitialAuth()
