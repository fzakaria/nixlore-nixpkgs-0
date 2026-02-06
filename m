From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urwid-readline: fix version metadata
Date: Fri, 06 Feb 2026 05:02:50 +0000
Message-ID: <487527.patch.db99bc932a49@nixpkgs.nixlore.dev>
In-Reply-To: <487527@nixpkgs.nixlore.dev>
References: <487527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487527/commits/db99bc932a49e3cdaa3010965088d5b93b571ee5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwid-readline/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/urwid-readline/default.nix b/pkgs/development/python-modules/urwid-readline/default.nix
index 3410e0442126..2debaea3a8e0 100644
--- a/pkgs/development/python-modules/urwid-readline/default.nix
+++ b/pkgs/development/python-modules/urwid-readline/default.nix
@@ -19,6 +19,11 @@ buildPythonPackage rec {
     hash = "sha256-HiMMLzVE/Qw/PR7LXACyfzblxrGYrbMoi3/e/QzqF34=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="0.15"' 'version="${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ urwid ];
