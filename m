From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-unwrapped: use nodejs-22
Date: Mon, 16 Feb 2026 14:44:10 +0000
Message-ID: <491062.patch.ca0d4341db14@nixpkgs.nixlore.dev>
In-Reply-To: <491062@nixpkgs.nixlore.dev>
References: <491062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491062/commits/ca0d4341db14db570e5b90508e8caf0ca4b543f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The (version of?) node-sass it uses doesn’t support nodejs-24, so let’s
lock it to nodejs 22

(cherry picked from commit 363fd7e4df4e953244142ba83a2465178317dff1)
---
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index 42a1e2e9e47d..111fd54dd3ed 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -6,6 +6,7 @@
   python3,
   pkg-config,
   pixman,
+  nodejs_22,
   cairo,
   pango,
   stdenv,
@@ -22,6 +23,8 @@ buildNpmPackage rec {
     hash = "sha256-RPFEquxMRnNW+L6azcDmrIKXG27DAF2PxDmSB3ErOHk=";
   };
 
+  nodejs = nodejs_22;
+
   npmDepsHash = "sha256-h4Ipmmo0Jf6/rzCAKtLLCYrUi1anVKZSgy/kcEKDQJg=";
 
   nativeBuildInputs = [
