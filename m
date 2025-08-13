From: "serenity" <98162476+NekoDrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atproto-goat: 0-unstable-2025-02-01 -> 0-unstable-2025-08-13
Date: Wed, 13 Aug 2025 13:42:47 +0000
Message-ID: <433401.patch.cc1cd74c7237@nixpkgs.nixlore.dev>
In-Reply-To: <433401@nixpkgs.nixlore.dev>
References: <433401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433401/commits/cc1cd74c723706e90b7c266e5f61ce10e1bba120
X-GitHub-Login: NekoDrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atproto-goat/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
index daf579357988..7889da55ebd2 100644
--- a/pkgs/by-name/at/atproto-goat/package.nix
+++ b/pkgs/by-name/at/atproto-goat/package.nix
@@ -11,20 +11,18 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
-    repo = "indigo";
-    rev = "fd270fbccf0ca858ed2eccdeff246a303c0be045";
-    hash = "sha256-1WK3tMz8WbuIGTHYwD0or+9D0KVezhnv3EDdK11KKp8=";
+    repo = "goat";
+    rev = "e79169f1d8fba9838274b1106d74751fc54eeb9c";
+    hash = "sha256-cLS44J6MlSSti7NRd9vSsdWXoYiMGwt3odg5p60W6ew=";
   };
 
   postPatch = ''
-    substituteInPlace cmd/goat/main.go \
+    substituteInPlace main.go \
       --replace-fail "versioninfo.Short()" '"${version}"' \
-      --replace-fail '"github.com/carlmjohnson/versioninfo"' ""
+      --replace-fail '"github.com/earthboundkid/versioninfo/v2"' ""
   '';
 
-  vendorHash = "sha256-pGc29fgJFq8LP7n/pY1cv6ExZl88PAeFqIbFEhB3xXs=";
-
-  subPackages = [ "cmd/goat" ];
+  vendorHash = "sha256-l9oSdTAO1YxfrBjMWJDzlmhaZkbo90FGTk5LedjbZB8=";
 
   passthru.updateScript = unstableGitUpdater {
     hardcodeZeroVersion = true;
@@ -32,7 +30,7 @@ buildGoModule rec {
 
   meta = {
     description = "Go AT protocol CLI tool";
-    homepage = "https://github.com/bluesky-social/indigo/blob/main/cmd/goat/README.md";
+    homepage = "https://github.com/bluesky-social/goat/blob/main/README.md";
     license = with lib.licenses; [
       mit
       asl20
