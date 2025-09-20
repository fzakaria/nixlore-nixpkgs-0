From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.urwid-satext: Drop auto-added passthru.updateScript
Date: Sat, 20 Sep 2025 19:27:12 +0000
Message-ID: <444745.patch.ea7ba9f1b432@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745/commits/ea7ba9f1b432902724d1920499958cb54803889f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update doesn't handle mercurial sources.
---
 pkgs/development/python-modules/urwid-satext/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/urwid-satext/default.nix b/pkgs/development/python-modules/urwid-satext/default.nix
index 5c4d35f1dda2..f3a9f15d13ab 100644
--- a/pkgs/development/python-modules/urwid-satext/default.nix
+++ b/pkgs/development/python-modules/urwid-satext/default.nix
@@ -32,6 +32,9 @@ buildPythonPackage rec {
   # no pytest tests exist
   doCheck = false;
 
+  # Default-added updateScript doesn't handle Mercurial sources
+  passthru.updateScript = null;
+
   meta = {
     description = "SàT extension widgets for Urwid";
     homepage = "https://libervia.org";
