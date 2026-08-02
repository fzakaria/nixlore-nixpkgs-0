From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 21:44:53 +0000
Message-ID: <545903.rc3700370080@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3686158611@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3686158611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3700370080
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1028,10 +1048,65 @@ Furthermore each update script will be passed the following environment variable
> [...]
>  While update scripts should not create commits themselves, `update.nix` supports automatically creating commits when running it with `--arg commit true`.
> -If you need to customize commit message, you can have the update script implement the `commit` feature.
> +If you need to customize commit message, you can have the update script implement the `commit` feature, as described in [update-script-supported-features][supported-features].
> +
> +### General Purpose Update Scripts
> +
> +For most software distributed by Nixpkgs, you don't have to write a custom `passthru.updateScript`, and Nixpkgs provides a few Nix functions that can be used instead.
> +These functions are described below.

It seems you judge if `nix-update` supports the `commit` feature by checking the source code of `nix-update-script`.  If so, I think you have some misunderstanding.

To judge if an `updateScript` supports the `commit` feature is to check if that `updateScript` can be run in a mode where its `stdout` contains only a [conforming JSON string][1] and nothing else.  Usually that info can be gathered from the CLI flags or source code of the `updateScript`.

So CLI flags or source code of `nix-update` should be checked, instead of the source code of `nix-update-script`.

**EDIT**: Oh, checking source code of `nix-update-script` also makes sense if we assume that author of `nix-update-script` knows `nix-update` well.

[1]: https://github.com/NixOS/nixpkgs/blob/e563ba71a7de7a39fdf25466269f07a64489c67f/pkgs/README.md?plain=1#L1039-L1072
