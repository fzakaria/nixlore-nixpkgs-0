From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: build against aws-lc
Date: Wed, 09 Dec 2026 11:44:04 +0000
Message-ID: <599779.c7549882482@nixpkgs.nixlore.dev>
In-Reply-To: <599779@nixpkgs.nixlore.dev>
References: <599779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599779#issuecomment-7549882482
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, dependencies don't seem to pick up aws-lc, even if i do something like this:
```diff
diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 3cd247798c91..77c9260cb042 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ aws-lc ]; # s2n-config has find_dependency(LibCrypto).
 
+  setupHook = ./setup-hook.sh; # set S2N_AWSLC_DIST_PKG for dependents so aws-lc is found
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
     (lib.cmakeBool "S2N_AWSLC_DIST_PKG" true)
diff --git a/pkgs/by-name/s2/s2n-tls/setup-hook.sh b/pkgs/by-name/s2/s2n-tls/setup-hook.sh
new file mode 100644
index 000000000000..76f6934a3948
--- /dev/null
+++ b/pkgs/by-name/s2/s2n-tls/setup-hook.sh
@@ -0,0 +1,6 @@
+addS2NAwsLcDist() {
+    prependToVar cmakeFlags "-DS2N_AWSLC_DIST_PKG=ON"
+    prependToVar cmakeFlags "-DS2N_USE_CRYPTO_SHARED_LIBS=ON"
+}
+
+postHooks+=(addS2NAwsLcDist)
```
So, this is where i'll call it, someone else may need to continue
