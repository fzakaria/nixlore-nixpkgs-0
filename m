From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: 0.20.2 -> 0.20.3
Date: Thu, 05 Mar 2026 19:34:17 +0000
Message-ID: <496975.patch.db2d5cec4c39@nixpkgs.nixlore.dev>
In-Reply-To: <496975@nixpkgs.nixlore.dev>
References: <496975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496975/commits/db2d5cec4c39ab575a3818d87895c3ee6f19da17
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release announcement: https://github.com/vicinaehq/vicinae/releases/tag/v0.20.3
Diff: https://github.com/vicinaehq/vicinae/compare/v0.20.2...v0.20.3
---
 pkgs/by-name/vi/vicinae/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 9e5e9f22a94e..a333943060ac 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -19,16 +19,17 @@
   stdenv,
   wayland,
   libxml2,
+  udevCheckHook,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.20.2";
+  version = "0.20.3";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mUHV5wFbtNt00XnghklltvJ/LRi+17fluGuFebQ0HEw=";
+    hash = "sha256-9xE2izQakApB+cgibErwyY3KAlc6F26UhgCw/Tak43c=";
   };
 
   apiDeps = fetchNpmDeps {
@@ -104,6 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "ExecStart=vicinae" "ExecStart=$out/bin/vicinae"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
   passthru.updateScript = ./update.sh;
 
   meta = {
