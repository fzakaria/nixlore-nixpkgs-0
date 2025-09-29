From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl.pkgs.Test2Harness: disable tests on riscv
Date: Mon, 29 Sep 2025 17:42:30 +0000
Message-ID: <447249.patch.4f223067fcc2@nixpkgs.nixlore.dev>
In-Reply-To: <447249@nixpkgs.nixlore.dev>
References: <447249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447249/commits/4f223067fcc2120628b2805d9e2e06172f1f7365
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e380e032a556..a8cd02a767ed 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33228,6 +33228,10 @@ with self;
       ./scripts/yath test -j $NIX_BUILD_CORES
     '';
 
+    # The t/integration/preload.t test is broken on riscv64
+    # https://github.com/Test-More/Test2-Harness/issues/290
+    doCheck = !stdenv.hostPlatform.isRiscV;
+
     propagatedBuildInputs = [
       DataUUID
       Importer
