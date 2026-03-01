From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3.pkgs.autodocsumm: mark as broken (conditionally)
Date: Sun, 01 Mar 2026 20:56:21 +0000
Message-ID: <495609.patch.a7b73cd3e197@nixpkgs.nixlore.dev>
In-Reply-To: <495609@nixpkgs.nixlore.dev>
References: <495609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495609/commits/a7b73cd3e19748043f409e59ab2f0b17e76c118a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #493540 .

- sphinx<9.0,>=4.0 not satisfied by version 9.1.0
---
 pkgs/development/python-modules/autodocsumm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/autodocsumm/default.nix b/pkgs/development/python-modules/autodocsumm/default.nix
index 0b576f6bc422..a2cc266e2634 100644
--- a/pkgs/development/python-modules/autodocsumm/default.nix
+++ b/pkgs/development/python-modules/autodocsumm/default.nix
@@ -31,5 +31,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/Chilipp/autodocsumm";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    # https://github.com/Chilipp/autodocsumm/issues/108
+    broken = lib.versionAtLeast sphinx.version "9.0";
   };
 }
