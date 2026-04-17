From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Fri, 17 Apr 2026 14:23:23 +0000
Message-ID: <510555.rc3101007314@nixpkgs.nixlore.dev>
In-Reply-To: <510555.rc3099347887@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev> <510555.rc3099347887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#discussion_r3101007314
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -208,6 +212,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      bash script/generate-licenses
>    '';
>  
> +  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    export LD_LIBRARY_PATH="${lib.makeLibraryPath [

The list keeps increasing:

```nix
zed-editor>    Compiling debug_adapter_extension v0.1.0 (/build/source/crates/debug_adapter_extension)
zed-editor>    Compiling zlog_settings v0.1.0 (/build/source/crates/zlog_settings)
zed-editor>     Finished `release` profile [optimized + debuginfo] target(s) in 36m 24s
zed-editor> error: creating test list failed
zed-editor> 
zed-editor> Caused by:
zed-editor>   for `zed::bin/zed`, command `/build/source/target/aarch64-unknown-linux-gnu/release/deps/zed-53ca162d0e56c674 --list --format terse` exited with exit code 127
zed-editor>   --- stdout:
zed-editor> 
zed-editor>   --- stderr:
zed-editor>   /build/source/target/aarch64-unknown-linux-gnu/release/deps/zed-53ca162d0e56c674: error while loading shared libraries: libasound.so.2: cannot open shared object file: No such file or directory
zed-editor> 
zed-editor>   ---
```
