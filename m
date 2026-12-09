From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.21.6 -> 0.24.0
Date: Wed, 09 Dec 2026 03:38:06 +0000
Message-ID: <590449.c7539464321@nixpkgs.nixlore.dev>
In-Reply-To: <590449@nixpkgs.nixlore.dev>
References: <590449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590449#issuecomment-7539464321
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin, we can build it in the sandbox by using the `preferIPv4Stack` fix from #581487, which Hythera linked (https://github.com/NixOS/nixpkgs/issues/581487#issuecomment-6548899958).

I've had to use that on many Gradle packages, for Hydra it doesn't matter since Hydra doesn't build it (unfree), but I believe it is a simple fix that is worth it. nixpkgs-review-gha and the community builder defaults are relaxed (I also use my machines on relaxed).
I'd prefer not to force users to disable the sandbox to use the package if we can, plus we don't need to keep explaining why GHA failed on darwin on every PR.

That should be enough, but there is a bug that needs one extra change until `pnpm_12` is updated.

darwin diff
```diff
diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -140,6 +140,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     TURBO_BINARY_PATH = lib.getExe turbo;
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Gradle can't connect to its daemon in the sandbox otherwise
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
   };
 
   # App has multiple gradle projects with different sets of dependencies.
@@ -164,6 +168,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export NIX_GRADLEFLAGS_COMPILE="''${nixGradleFlags[@]}"
 
     cp packages/app-lib/.env.prod packages/app-lib/.env
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # pnpm < 12.19 bin shims fail in the darwin sandbox under macOS's /bin/sh
+    # https://github.com/pnpm/pnpm/issues/17750
+    patchShebangs --build $(find . -type d -path '*/node_modules/.bin')
   '';
 
   postInstall =
```
