From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/82] python3Packages.anki-mac-helper: use Swift platform triple
Date: Wed, 14 Oct 2026 12:58:22 +0000
Message-ID: <574002.patch.47a56e43a685@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/47a56e43a685dca07884ae8c512a605320775ff9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift 6.4 propagates the 27.0 SDK, which drops support for deployment
targets older than 12.0. Using the platform triple lets us pick up the
correct version for the default deployment target in Nixpkgs.
---
 pkgs/development/python-modules/anki-mac-helper/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 376ad36d115d..5738256e1739 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -9,7 +9,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anki-mac-helper";
-  inherit (anki) version src;
+  version = "0.1.1";
+
+  inherit (anki) src;
   pyproject = true;
 
   sourceRoot = "${finalAttrs.src.name}/qt/mac";
