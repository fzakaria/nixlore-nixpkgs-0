From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripwire: 0.5.0 -> 0.6.1
Date: Sun, 20 Sep 2026 02:40:41 +0000
Message-ID: <564985.c5747111202@nixpkgs.nixlore.dev>
In-Reply-To: <564985@nixpkgs.nixlore.dev>
References: <564985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564985#issuecomment-5747111202
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclosure: LLM-assisted by ChatGPT 5.6

Builds and `--help` runs with:

```diff
diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index b8967b03869a..8bba0f62dc78 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     prependToVar cmakeFlags "-DCMAKE_C_COMPILER_AR=$(command -v $AR)"
     prependToVar cmakeFlags "-DCMAKE_C_COMPILER_RANLIB=$(command -v $RANLIB)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_AR=$(command -v $AR)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_RANLIB=$(command -v $RANLIB)"
   '';
 
   cmakeFlags = [
```
