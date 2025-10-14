From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: fix cargoDeps inherited attribute overriding
Date: Tue, 14 Oct 2025 08:11:11 +0000
Message-ID: <435239.rc2428294045@nixpkgs.nixlore.dev>
In-Reply-To: <435239.patch.04c3e0defa78@nixpkgs.nixlore.dev>
References: <435239@nixpkgs.nixlore.dev> <435239.patch.04c3e0defa78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435239#discussion_r2428294045
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -82,6 +78,8 @@ lib.extendMkDerivation {
>        RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
>      }
>      // {
> +      name = args.name or "${finalAttrs.pname}-${finalAttrs.version}";

Do you think it would be possible to just skip this?
```suggestion
      # empty, effectively same as: `inherit (finalAttrs) name;`
```
