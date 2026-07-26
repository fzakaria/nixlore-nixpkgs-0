From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttyd: modernize
Date: Sun, 26 Jul 2026 21:06:49 +0000
Message-ID: <546064.patch.f8da08740c79@nixpkgs.nixlore.dev>
In-Reply-To: <546064@nixpkgs.nixlore.dev>
References: <546064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546064/commits/f8da08740c79b5aadb97b2d1053e093c755f734d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tt/ttyd/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/ttyd/package.nix b/pkgs/by-name/tt/ttyd/package.nix
index 801de3173d00..0de3848bd89a 100644
--- a/pkgs/by-name/tt/ttyd/package.nix
+++ b/pkgs/by-name/tt/ttyd/package.nix
@@ -10,17 +10,22 @@
   json_c,
   libuv,
   zlib,
+  versionCheckHook,
   nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ttyd";
   version = "1.7.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "tsl0922";
     repo = "ttyd";
     tag = finalAttrs.version;
-    sha256 = "sha256-7e08oBKU7BMZ8328qCfNynCSe7LVZ88+iQZRRKl2YkY=";
+    hash = "sha256-7e08oBKU7BMZ8328qCfNynCSe7LVZ88+iQZRRKl2YkY=";
   };
 
   nativeBuildInputs = [
@@ -41,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.tests = {
     inherit (nixosTests) ttyd;
   };
