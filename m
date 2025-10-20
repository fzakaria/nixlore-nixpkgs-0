From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] try to set JULIA_TEST_USE_MULTIPLE_WORKERS=false on darwin
Date: Mon, 20 Oct 2025 09:20:45 +0000
Message-ID: <453799.patch.0260bea30200@nixpkgs.nixlore.dev>
In-Reply-To: <453799@nixpkgs.nixlore.dev>
References: <453799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453799/commits/0260bea30200b0b221bdd746ddaa11ccbc0d7869
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic-bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index 53596583f5ee..a2789c86080f 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation {
   doInstallCheck = true;
 
   preInstallCheck = ''
-    export JULIA_TEST_USE_MULTIPLE_WORKERS=true
+    export JULIA_TEST_USE_MULTIPLE_WORKERS=${if stdenv.hostPlatform.isDarwin then "false" else "true"}
     # Some tests require read/write access to $HOME.
     # And $HOME cannot be equal to $TMPDIR as it causes test failures
     export HOME=$(mktemp -d)
