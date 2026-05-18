From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.koji: correct mixed license metadata
Date: Mon, 18 May 2026 16:09:45 +0000
Message-ID: <521630.patch.8ad6efa93dcb@nixpkgs.nixlore.dev>
In-Reply-To: <521630@nixpkgs.nixlore.dev>
References: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630/commits/8ad6efa93dcbcc46a5b1a985052060e855ba6be8
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pinned 1.36.0 distribution installs GPL-2.0-or-later code in
koji/rpmdiff.py and koji/arch.py alongside LGPL-2.1-only library code.
Record both licenses from those headers and COPYING.

Assisted-by: OpenCode (GPT-6.1 Sol)
Assisted-by: Codex CLI (gpt-5.6-sol)
---
 pkgs/development/python-modules/koji/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
index 1291487efdef..37d7d3c61970 100644
--- a/pkgs/development/python-modules/koji/default.nix
+++ b/pkgs/development/python-modules/koji/default.nix
@@ -35,7 +35,10 @@ buildPythonPackage rec {
     description = "Python library for the Koji build system";
     homepage = "https://pagure.io/koji/";
     changelog = "https://pagure.io/koji/blob/koji-${version}/f/docs/source/release_notes/release_notes_${version}.rst";
-    license = lib.licenses.lgpl2Plus;
+    license = with lib.licenses; [
+      lgpl21Only
+      gpl2Plus
+    ];
     maintainers = with lib.maintainers; [ caniko ];
   };
 }
