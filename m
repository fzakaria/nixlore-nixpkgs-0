From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmtime: binary missing from PATH
Date: Wed, 08 Oct 2025 17:22:39 +0000
Message-ID: <449638.c3382532938@nixpkgs.nixlore.dev>
In-Reply-To: <449638@nixpkgs.nixlore.dev>
References: <449638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449638#issuecomment-3382532938
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pgattic 
> Experiencing this issue too. Are there plans to fix this?

You should be able to use `wasmtime.out` in `mkShell`'s `packages`, which should add it to `$PATH`.

---

To fix it in nixpkgs, I *think* the approach is to add a `wasmtime.lib` output, but I haven't read enough of the docs yet.
```patch
diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index c17c58286024..049c09ed63e2 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   outputs = [
     "out"
     "dev"
+    "lib"
   ];

   nativeBuildInputs = [
@@ -55,10 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # error: linker `rust-lld` not found
       !isAarch64;

-  # prevent $out from being propagated to $dev:
-  # the library and header files are not dependent on the binaries
-  propagatedBuildOutputs = [ ];
-
   postInstall =
     let
       inherit (stdenv.hostPlatform.rust) cargoShortTarget;
```
^ we'd also have to fix the postInstall.

I'll amend #449582 later if I can make time.
