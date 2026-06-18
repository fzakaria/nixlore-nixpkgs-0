From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchance: Fix startup failure
Date: Thu, 18 Jun 2026 00:43:59 +0000
Message-ID: <532833.patch.4f864d6553f9@nixpkgs.nixlore.dev>
In-Reply-To: <532833@nixpkgs.nixlore.dev>
References: <532833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532833/commits/4f864d6553f91c47d852899969b2d87074b2dc73
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cgitb` was removed since Python 3.13. Patchance was broken in
`nixos-25.05` and also broken in `nixos-26.11`. It fails to start with

> ModuleNotFoundError: No module named 'cgitb'

That `cgitb` import is unused anyway. Just adding a patch removing it.
---
 pkgs/by-name/pa/patchance/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/patchance/package.nix b/pkgs/by-name/pa/patchance/package.nix
index 577d1dfab333..70e0d7cba09b 100644
--- a/pkgs/by-name/pa/patchance/package.nix
+++ b/pkgs/by-name/pa/patchance/package.nix
@@ -53,6 +53,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     done
   '';
 
+  postPatch = ''
+    # Fix startup with Python 3.13: cgitb was removed and this import is unused.
+    substituteInPlace src/patchbay/patchcanvas/portgroup_widget.py \
+      --replace-fail 'from cgitb import text' ""
+  '';
+
   meta = {
     homepage = "https://github.com/Houston4444/Patchance";
     description = "JACK Patchbay GUI";
