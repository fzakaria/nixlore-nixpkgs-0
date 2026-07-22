From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deterministic-uname: set pname and version
Date: Wed, 22 Jul 2026 10:04:00 +0000
Message-ID: <544494.patch.cc65da66f81f@nixpkgs.nixlore.dev>
In-Reply-To: <544494@nixpkgs.nixlore.dev>
References: <544494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544494/commits/cc65da66f81f2371d601c49031fe808d2c576dfa
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- As part of https://github.com/NixOS/nixpkgs/issues/485742
- Set initial version to lib.trivial.release, since this is an internal nixpkgs tool.
---
 pkgs/by-name/de/deterministic-uname/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deterministic-uname/package.nix b/pkgs/by-name/de/deterministic-uname/package.nix
index 7f2047400999..680a73b54a19 100644
--- a/pkgs/by-name/de/deterministic-uname/package.nix
+++ b/pkgs/by-name/de/deterministic-uname/package.nix
@@ -10,7 +10,8 @@
 }:
 
 replaceVarsWith {
-  name = "uname";
+  pname = "uname";
+  version = lib.trivial.release;
 
   src = ./deterministic-uname.sh;
 
