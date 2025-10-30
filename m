From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minhtml: 0.16.4 -> 0.18.1
Date: Thu, 30 Oct 2025 09:17:03 +0000
Message-ID: <456236.rc2477025520@nixpkgs.nixlore.dev>
In-Reply-To: <456236.patch.5516393ce39a@nixpkgs.nixlore.dev>
References: <456236@nixpkgs.nixlore.dev> <456236.patch.5516393ce39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456236#discussion_r2477025520
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minhtml/package.nix b/pkgs/by-name/mi/minhtml/package.nix
> @@ -20,6 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>    postPatch = ''
>      cp ${./Cargo.lock} Cargo.lock
> +    chmod +w Cargo.lock

This update increased the lockfile by around 700 lines.
How about we switch to `fetchCrate` instead of `fetchFromGithub`?

```console
> curl -OL https://crates.io/api/v1/crates/minify-html/0.18.1/download
> tar xvf download
> find minify-html-0.18.1 -name Cargo.lock
minify-html-0.18.1/Cargo.lock
```

refs:

* https://github.com/NixOS/nixpkgs/blob/e4d34879ccc96dc581ba7abd4e0b6a225f79de74/pkgs/by-name/js/jsonschema-cli/package.nix#L13-L17
* https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958232449
* `https://github.com/wilsonzlin/minify-html/issues/255#issuecomment-3443203839` # Thanks for this comment!
