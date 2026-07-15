From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] runCommandWith: stop doing a no-op merge
Date: Wed, 15 Jul 2026 02:09:35 +0000
Message-ID: <542035.patch.7f6463e135d0@nixpkgs.nixlore.dev>
In-Reply-To: <542035@nixpkgs.nixlore.dev>
References: <542035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542035/commits/7f6463e135d037805c449beca196d06a38b53622
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index a5ea92735963..5717eecc500e 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -82,8 +82,6 @@ rec {
         enableParallelBuilding = true;
         inherit buildCommand name;
         passAsFile = defaultPassAsFile ++ (derivationArgs.passAsFile or [ ]);
-      }
-      // {
         ${if !derivationArgs ? meta then "pos" else null} =
           let
             args = builtins.attrNames derivationArgs;
