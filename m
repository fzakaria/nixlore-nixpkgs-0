From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mitmproxy-macos: fix download hash
Date: Sat, 06 Dec 2025 18:48:09 +0000
Message-ID: <468492.patch.c568a8a98af5@nixpkgs.nixlore.dev>
In-Reply-To: <468492@nixpkgs.nixlore.dev>
References: <468492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468492/commits/c568a8a98af5abc23ffe63dd60c4cefe78375595
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version updated silently when mitmproxy did, leading to a Hydra failure.
---
 pkgs/development/python-modules/mitmproxy-macos/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
index 3193cc4b405d..551e0f9911b2 100644
--- a/pkgs/development/python-modules/mitmproxy-macos/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-macos/default.nix
@@ -10,13 +10,14 @@ buildPythonPackage rec {
   inherit (mitmproxy-rs) version;
   format = "wheel";
 
+  # Note: if this isn't downloading, its because mitmproxy-rs updated without also updating this.
   src = fetchPypi {
     pname = "mitmproxy_macos";
     inherit version;
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-NArp10yhERk7Hhw5fIU+ekbupyldyzpLQdKgebiUpOM=";
+    hash = "sha256-baAfEY4hEN3wOEicgE53gY71IX003JYFyyZaNJ7U8UA=";
   };
 
   # repo has no python tests
