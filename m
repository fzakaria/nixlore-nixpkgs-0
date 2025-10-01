From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: rust: Make rustcTargetSpec the primary entrypoint
Date: Wed, 01 Oct 2025 08:19:41 +0000
Message-ID: <446668.rc2393808956@nixpkgs.nixlore.dev>
In-Reply-To: <446668.patch.8920a833278a@nixpkgs.nixlore.dev>
References: <446668@nixpkgs.nixlore.dev> <446668.patch.8920a833278a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446668#discussion_r2393808956
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -274,35 +274,34 @@ where they are known to differ. But there are ways to customize the argument:
> [...]
> -   `${stdenv.hostPlatform.rust.rustcTarget}.json`, and the path of that file
> -   will be used instead.
> +   `stdenv.hostPlatform.rust.rustcTargetSpec` with the path to the custom
> +   target specification JSON file.
> +
> +   Note that some tools like Cargo and some crates like `cc` make use of the
> +   file name of the target JSON.  Therefore, do not use
> +   `./path/to/target-spec.json` directly, be cause it will be renamed by Nix.

```suggestion
   `./path/to/target-spec.json` directly, because it will be renamed by Nix.
```
