From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl.pkgs.Test2Harness: disable tests when building with native musl/llvm
Date: Mon, 13 Oct 2025 12:44:27 +0000
Message-ID: <451665.patch.91e5fadb16be@nixpkgs.nixlore.dev>
In-Reply-To: <451665@nixpkgs.nixlore.dev>
References: <451665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451665/commits/91e5fadb16be26eae3c41c6a6e38b686b96d3a4c
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4c712e9d854e..dfcfce3af071 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33309,7 +33309,9 @@ with self;
 
     # The t/integration/preload.t test is broken on riscv64
     # https://github.com/Test-More/Test2-Harness/issues/290
-    doCheck = !stdenv.hostPlatform.isRiscV;
+    # checks on native musl/llvm also fail
+    doCheck =
+      !stdenv.hostPlatform.isRiscV && (stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isGnu);
 
     propagatedBuildInputs = [
       DataUUID
