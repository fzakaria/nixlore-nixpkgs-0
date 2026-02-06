From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/68] quivira: refactor
Date: Fri, 06 Feb 2026 21:30:19 +0000
Message-ID: <487760.patch.f9b378abe993@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/f9b378abe9932224d33ac7b7cffc0f2d2764627b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/qu/quivira/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quivira/package.nix b/pkgs/by-name/qu/quivira/package.nix
index b90e4fc6e068..d00ba2b3424e 100644
--- a/pkgs/by-name/qu/quivira/package.nix
+++ b/pkgs/by-name/qu/quivira/package.nix
@@ -1,10 +1,8 @@
 { lib, fetchurl }:
-let
+fetchurl {
   pname = "quivira";
   version = "4.1";
-in
-fetchurl {
-  inherit pname version;
+
   url = "http://www.quivira-font.com/files/Quivira.otf";
 
   # Download the source file to a temporary directory so that $out can be a
