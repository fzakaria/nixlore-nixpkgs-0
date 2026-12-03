From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_rocqPackages.autosubst:_1.9_=E2=86=92_1.10?=
Date: Thu, 03 Dec 2026 08:04:40 +0000
Message-ID: <596954.patch.cde14087fd7a@nixpkgs.nixlore.dev>
In-Reply-To: <596954@nixpkgs.nixlore.dev>
References: <596954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596954/commits/cde14087fd7abec6a0a6b9ee9c58296b17e5af9b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 805ee6d9a0b8926a39da711f5e969c64f6e42060)
---
 pkgs/development/rocq-modules/autosubst/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/autosubst/default.nix b/pkgs/development/rocq-modules/autosubst/default.nix
index 6671c0645315..c95269e26d81 100644
--- a/pkgs/development/rocq-modules/autosubst/default.nix
+++ b/pkgs/development/rocq-modules/autosubst/default.nix
@@ -15,6 +15,7 @@ mkCoqDerivation {
   release."1.7".hash = "sha256-qoyteQ5W2Noxf12uACOVeHhPLvgmTzrvEo6Ts+FKTGI=";
   release."1.8".hash = "sha256-n0lD8D+tjqkDDjFiE4CggxczOPS5TkEnxpB3zEwWZ2I=";
   release."1.9".hash = "sha256-XiLZjMc+1iwRGOstfLm/WQRF6FTdX6oJr5urn3wmLlA=";
+  release."1.10".hash = "sha256-HmCm1HUAeXtK1pcim2hF2nTPAOwPkqceUA+UAhc0N5w=";
 
   inherit version;
   defaultVersion =
@@ -23,6 +24,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
+      (case (range "9.0" "9.3") "1.10")
       (case (range "8.14" "9.1") "1.9")
       (case (range "8.14" "8.18") "1.8")
       (case (range "8.10" "8.13") "1.7")
