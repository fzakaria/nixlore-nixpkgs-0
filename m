From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] perlPackages.Test2Harness: disable checks on cygwin
Date: Tue, 30 Sep 2025 16:25:06 +0000
Message-ID: <447520.patch.edac4bc75b69@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/edac4bc75b697e2168ea0e777a3f4b8eb414c9be
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d80eff922271..46957c2f3bde 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33244,7 +33244,8 @@ with self;
 
     # The t/integration/preload.t test is broken on riscv64
     # https://github.com/Test-More/Test2-Harness/issues/290
-    doCheck = !stdenv.hostPlatform.isRiscV;
+    # There seems to be a similar failure on cygwin
+    doCheck = !stdenv.hostPlatform.isRiscV && !stdenv.buildPlatform.isCygwin;
 
     propagatedBuildInputs = [
       DataUUID
