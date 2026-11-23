From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr-core: 0.1.20 -> 0.1.22, herdr-desktop: 0.1.15 -> 0.1.16
Date: Mon, 23 Nov 2026 10:50:36 +0000
Message-ID: <592043.rc4664757718@nixpkgs.nixlore.dev>
In-Reply-To: <592043.patch.0fb4b060c291@nixpkgs.nixlore.dev>
References: <592043@nixpkgs.nixlore.dev> <592043.patch.0fb4b060c291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592043#discussion_r4664757718
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
> @@ -129,7 +129,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>            '"Managed by nix: update it there."'
>  
>        # The tests use /var/tmp, which the sandbox lacks.
> -      for f in src/{mod_files.rs,mods.rs,mods/lifecycle_tests.rs,mods/render_tests.rs,update_notes.rs,window.rs}; do
> +      for f in src/{main.rs,mods/lifecycle_tests.rs,update_notes.rs,window.rs}; do
>          substituteInPlace "$f" --replace-fail /var/tmp "$TMPDIR"
>        done

`src/main.rs` only holds the default of `test_tmp()`. 

`src/update_notes.rs` and `src/mods/lifecycle_tests.rs` use `/var/tmp` paths that no test creates on disk. One test in `src/window.rs` still hardcodes it:

```suggestion
      # This test ignores HERDR_TEST_TMPDIR and uses /var/tmp, which the sandbox
      # lacks; drop this once https://github.com/herdrdev/herdr-app/pull/1360 is released.
      substituteInPlace src/window.rs \
        --replace-fail 'std::path::PathBuf::from("/var/tmp")' 'crate::test_tmp()'
```
