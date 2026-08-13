From: "Aleph Casara" <70831534+AlephCasara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] deepseek-harness: fix install check shell syntax
Date: Thu, 13 Aug 2026 23:07:24 +0000
Message-ID: <552467.patch.b47d130fad92@nixpkgs.nixlore.dev>
In-Reply-To: <552467@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467/commits/b47d130fad92c94b5ac51345b5ebcb1158d55a0d
X-GitHub-Login: AlephCasara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepseek-harness/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 474656bcc2a4..d4ba86413e9e 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -513,12 +513,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     landlock="$(
       LANDLOCK_ENTRY="$app/node_modules/@deepseek-ai/node-addon-landlock-run/lib/index.js" \
-        ${lib.getExe runtimeNode} --input-type=module <<'NODE'
-      import { pathToFileURL } from "node:url";
-
-      const entry = await import(pathToFileURL(process.env.LANDLOCK_ENTRY));
-      process.stdout.write(entry.launcherPath());
-      NODE
+        ${lib.getExe runtimeNode} --input-type=module --eval \
+          'import { pathToFileURL } from "node:url"; const entry = await import(pathToFileURL(process.env.LANDLOCK_ENTRY)); process.stdout.write(entry.launcherPath());'
     )"
 
     test -x "$landlock"
