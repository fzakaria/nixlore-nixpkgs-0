From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 15:26:55 +0000
Message-ID: <545903.rc3699514676@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3686158611@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3686158611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3699514676
X-GitHub-Login: doronbehar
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

> `nix-update` probably does not support the `commit` feature. (I am not sure though. I just checked its cli flags.)

Correct:

https://github.com/NixOS/nixpkgs/blob/d977555e47e235325f2cff06a7d9ba72a8ed6222/pkgs/by-name/ni/nix-update/nix-update-script.nix#L1-L11

> One thing to note is that `genericUpdater` (and updaters implemented via it, such as `gitUpdater`, `httpTwoLevelsUpdater` and `directoryListingUpdater`) and `unstableGitUpdater` support the `commit` feature.

Indeed, I will do that once I will actually document these functions. I want to get your :+1: on other changes first.
