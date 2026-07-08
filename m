From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Wed, 08 Jul 2026 01:55:45 +0000
Message-ID: <526033.rc3540731382@nixpkgs.nixlore.dev>
In-Reply-To: <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3540731382
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -54,6 +58,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> +  # agy runs agent commands inside its own nsjail, which bind-mounts only the
> +  # host's /lib, /lib64 and every directory on $PATH. On NixOS the binary's
> +  # glibc interpreter lives in /nix/store (on none of those), so the jail cannot
> +  # exec it and command execution fails; agy then falls back to running
> +  # unsandboxed on the host. Putting /nix/store on $PATH makes nsjail bind-mount
> +  # the store into the jail so the interpreter and every tool/library resolve.
> +  postFixup = lib.optionalString stdenvNoCC.isLinux ''

suggestion (non-blocking): Use `stdenvNoCC.hostPlatform.isLinux` and `builtins.storeDir`.

`stdenvNoCC.hostPlatform.isLinux` is the modern standard. Using `builtins.storeDir` avoids hardcoding `/nix/store` and ensures correct behavior on custom store configurations.

```diff
-  postFixup = lib.optionalString stdenvNoCC.isLinux ''
-    wrapProgram $out/bin/agy --suffix PATH : /nix/store
+  postFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    wrapProgram $out/bin/agy --suffix PATH : ${builtins.storeDir}
```
