From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] owntracks-recorder: 1.0.1 -> 1.0.7
Date: Fri, 20 Nov 2026 10:22:30 +0000
Message-ID: <590798.patch.04165a262948@nixpkgs.nixlore.dev>
In-Reply-To: <590798@nixpkgs.nixlore.dev>
References: <590798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590798/commits/04165a26294843f2bba3e015874b15e644b4f5d7
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owntracks-recorder/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owntracks-recorder/package.nix b/pkgs/by-name/ow/owntracks-recorder/package.nix
index 9f027cdce828..a659d1ffd17a 100644
--- a/pkgs/by-name/ow/owntracks-recorder/package.nix
+++ b/pkgs/by-name/ow/owntracks-recorder/package.nix
@@ -21,13 +21,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "owntracks-recorder";
-  version = "1.0.1";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "owntracks";
     repo = "recorder";
     rev = finalAttrs.version;
-    hash = "sha256-/nLt8R8s3k6MQhtMXOLUDluuU7eNwZGYh5/km8tXtiE=";
+    hash = "sha256-kob2hKz8sgMhJbZP7kE7Seo4n2+TAw0a8Pd2c73ptJs=";
   };
 
   nativeBuildInputs = [
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getDev libsodium)
   ];
 
+  # Upstream only links in `libm` when `WITH_LUA = no`, and otherwise expects lua's pkg-config to provide it.
+  # The lua pkg-config in nixpkgs doesn't provide it, so we have to link it in explictily.
+  makeFlags = [ "LIBLM=yes" ];
+
   configurePhase = ''
     runHook preConfigure
 
