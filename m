From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.perl: pass in prefixed ranlib
Date: Sat, 07 Mar 2026 02:29:45 +0000
Message-ID: <497424.patch.252737d43689@nixpkgs.nixlore.dev>
In-Reply-To: <497424@nixpkgs.nixlore.dev>
References: <497424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497424/commits/252737d43689cbe9b1650a5fab4c4a0c700879bb
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error:
  bash: line 1: ranlib: command not found
---
 pkgs/development/interpreters/perl/interpreter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 06bfeee4cd71..3b10f869ca7b 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -172,6 +172,7 @@ stdenv.mkDerivation (
                   "-Dcc=${stdenv.cc.targetPrefix}cc"
                   "-Dnm=${stdenv.cc.targetPrefix}nm"
                   "-Dar=${stdenv.cc.targetPrefix}ar"
+                  "-Dranlib=${stdenv.cc.targetPrefix}ranlib"
                 ]
               else
                 [
