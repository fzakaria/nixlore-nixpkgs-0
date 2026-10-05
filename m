From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.graph-tool: mark broken for Clang < 22
Date: Mon, 05 Oct 2026 21:17:31 +0000
Message-ID: <570634.patch.4935c914040c@nixpkgs.nixlore.dev>
In-Reply-To: <570634@nixpkgs.nixlore.dev>
References: <570634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570634/commits/4935c914040c33d80607202b25afbe1dfb175289
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation using Clang 21 causes an ICE.
---
 pkgs/development/python-modules/graph-tool/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 13ca2e980174..bda4326bfab5 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -123,5 +123,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://git.skewed.de/count0/graph-tool/commits/release-${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.mjoerg ];
+    broken = stdenv.cc.isClang && lib.versionOlder stdenv.cc.version "22";
   };
 })
