From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inframap: add changelog to meta
Date: Wed, 13 Aug 2025 10:01:56 +0000
Message-ID: <433338.patch.96eb5b2ae654@nixpkgs.nixlore.dev>
In-Reply-To: <433338@nixpkgs.nixlore.dev>
References: <433338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433338/commits/96eb5b2ae6549ec0938f992c7bcdd805f43591c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inframap/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inframap/package.nix b/pkgs/by-name/in/inframap/package.nix
index 56a9bdac425d..c1ef9fb76f4b 100644
--- a/pkgs/by-name/in/inframap/package.nix
+++ b/pkgs/by-name/in/inframap/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
 }:
+
 buildGoModule rec {
   pname = "inframap";
   version = "0.8.0";
@@ -10,14 +11,14 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "cycloidio";
     repo = "inframap";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-IdXP/gw81rQsaHz+uwEB9ThtHlbPYLXcYTYdwJynpVU=";
   };
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/cycloidio/inframap/cmd.Version=${version}"
+    "-X=github.com/cycloidio/inframap/cmd.Version=${version}"
   ];
 
   vendorHash = "sha256-cEKrxuuksMEEVJEZ9/ZU2/MMxWZKlO05DkNX4n3ug/0=";
@@ -25,6 +26,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Read your tfstate or HCL to generate a graph specific for each provider, showing only the resources that are most important/relevant";
     homepage = "https://github.com/cycloidio/inframap";
+    changelog = "https://github.com/cycloidio/inframap/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ urandom ];
   };
