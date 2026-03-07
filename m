From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.caldav: fix build on darwin
Date: Sat, 07 Mar 2026 13:33:07 +0000
Message-ID: <497559.patch.19a3cfa4b6b8@nixpkgs.nixlore.dev>
In-Reply-To: <497559@nixpkgs.nixlore.dev>
References: <497559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497559/commits/19a3cfa4b6b8cf2db29db7ebfc45421a278f3109
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 4403aff4125f..f1ff65d29865 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage rec {
     hash = "sha256-xtxWDlYESIwkow/YdjaUAkJ/x2jdUyhqfSRycJVLncY=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = [
     hatchling
     hatch-vcs
