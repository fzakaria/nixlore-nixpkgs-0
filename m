From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libglycin{,-gtk4}: fix cross compilation, enable strictDeps
Date: Fri, 29 May 2026 18:19:43 +0000
Message-ID: <523487.rc3326175641@nixpkgs.nixlore.dev>
In-Reply-To: <523487.rc3323975709@nixpkgs.nixlore.dev>
References: <523487@nixpkgs.nixlore.dev> <523487.rc3323975709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523487#discussion_r3326175641
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin-gtk4/package.nix b/pkgs/by-name/li/libglycin-gtk4/package.nix
> @@ -79,13 +79,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
>    postFixup = ''
>      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
>      moveToOutput "share/doc" "$devdoc"
>    '';
>  
> +  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;

i could explain the interaction between these two lines (if you want this in the patch? it's doubly confusing because meson/cargo totally overloads the word "target"; i'm familiar with `$flavor` to mean `debug`/`release`/etc but idk if that's widespread or just more jargon):
```
+    # `cargo build` outputs to ./target/$flavor but setting `CARGO_BUILD_TARGET=$target`
+    # causes it to output to ./target/$target/$flavor instead.
     substituteInPlace libglycin/meson.build --replace-fail \
       "cargo_output = cargo_target_dir / rust_target" \
       "cargo_output = cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target"
```

but i can't actually explain why to use `stdenv.hostPlatform.rust.cargoShortTarget` v.s. `stdenv.hostPlatform.rust.rustcTargetSpec` v.s. `rust.lib.envVars.rustBuildPlatform`. of the options, i chose the values i did based on `grep`ing the codebase and going with the most widespread idiom. i believe Artturin was the first to introduce this idiom, if you'd like to consult the source?
