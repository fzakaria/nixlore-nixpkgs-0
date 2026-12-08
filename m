From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_rocqPackages.mathcomp-word:_3.5_=E2=86=92_3.6?=
Date: Tue, 08 Dec 2026 06:19:00 +0000
Message-ID: <599082.patch.27b020596d91@nixpkgs.nixlore.dev>
In-Reply-To: <599082@nixpkgs.nixlore.dev>
References: <599082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599082/commits/27b020596d91c8c77093c8583cde257782e1fbce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e978e8ea7b75eb43f62fa6a84c6ce8f0f2b35e36)
---
 pkgs/development/rocq-modules/mathcomp-word/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/mathcomp-word/default.nix b/pkgs/development/rocq-modules/mathcomp-word/default.nix
index 56a80acd4b16..7542faca7684 100644
--- a/pkgs/development/rocq-modules/mathcomp-word/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-word/default.nix
@@ -48,6 +48,7 @@ mkRocqDerivation {
 
   releaseRev = v: "v${v}";
 
+  release."3.6".hash = "sha256-h9NsFzBWoOugJ5UuEIBU0nN0qG0hyycvxAn1XvS2yTU=";
   release."3.5".hash = "sha256-ur6XGhTUQ1XdcyC6RERYaTwyzL58mWwdihY/yemjfQg=";
   release."3.4".hash = "sha256-AnyiM5B7JJZI5LR0vSi6baVIx9SibYRiho7UBg1uV5w=";
   release."3.3".hash = "sha256-Zn9245fr0OhgaXjWlIO1QwSxrQYetj7qPHwZAXTdqNc=";
@@ -75,6 +76,7 @@ mkRocqDerivation {
     lib.switch
       [ rocq-core.rocq-version mathcomp.version ]
       [
+        (case (range "8.19" "9.3") (isGe "2.4") "3.6")
         (case (range "8.16" "9.3") (isGe "2.0") "3.5")
         (case (range "8.12" "8.20") (range "1.12" "1.19") "2.4")
       ]
