From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webtunnel: 0-unstable-2024-07-06 -> 0.0.3, build on all golang platforms
Date: Tue, 02 Sep 2025 05:32:22 +0000
Message-ID: <439425.patch.4b09d9ceb7cc@nixpkgs.nixlore.dev>
In-Reply-To: <439425@nixpkgs.nixlore.dev>
References: <439425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439425/commits/4b09d9ceb7cce20ca43ea15679648ad31842b954
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webtunnel/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
index a0dea74b358f..0ddaeef6860b 100644
--- a/pkgs/by-name/we/webtunnel/package.nix
+++ b/pkgs/by-name/we/webtunnel/package.nix
@@ -3,16 +3,18 @@
   buildGoModule,
   fetchFromGitLab,
 }:
-buildGoModule {
+
+buildGoModule rec {
   pname = "webtunnel";
-  version = "0-unstable-2024-07-06"; # package is not versioned upstream
+  version = "0.0.3";
+
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
     group = "tpo";
     owner = "anti-censorship/pluggable-transports";
     repo = "webtunnel";
-    rev = "e64b1b3562f3ab50d06141ecd513a21ec74fe8c6";
-    hash = "sha256-25ZtoCe1bcN6VrSzMfwzT8xSO3xw2qzE4Me3Gi4GbVs=";
+    rev = "v${version}";
+    hash = "sha256-HB95GCIJeO5fKUW23VHrtNZdc9x9fk2vnmI9JogDWSQ=";
   };
 
   vendorHash = "sha256-3AAPySLAoMimXUOiy8Ctl+ghG5q+3dWRNGXHpl9nfG0=";
@@ -22,7 +24,5 @@ buildGoModule {
     homepage = "https://community.torproject.org/relay/setup/webtunnel/";
     maintainers = [ lib.maintainers.gbtb ];
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
   };
-
 }
