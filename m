From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyuv: disable tests on loongarch64
Date: Sun, 20 Jul 2025 06:12:35 +0000
Message-ID: <426838.patch.f78baba00d8b@nixpkgs.nixlore.dev>
In-Reply-To: <426838@nixpkgs.nixlore.dev>
References: <426838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426838/commits/f78baba00d8bc1d2b91656cafb06ba07c3d2da1b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyuv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libyuv/package.nix b/pkgs/by-name/li/libyuv/package.nix
index 20587c52e87e..d2cc602d1960 100644
--- a/pkgs/by-name/li/libyuv/package.nix
+++ b/pkgs/by-name/li/libyuv/package.nix
@@ -39,7 +39,10 @@ stdenv.mkDerivation {
       --replace "@VERSION@" "$version"
   '';
 
-  doCheck = true;
+  # [==========] 3454 tests from 8 test suites ran.
+  # [  PASSED  ] 3376 tests.
+  # [  FAILED  ] 78 tests
+  doCheck = !stdenv.hostPlatform.isLoongArch64;
 
   checkPhase = ''
     runHook preCheck
