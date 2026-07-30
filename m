From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Thu, 30 Jul 2026 20:02:10 +0000
Message-ID: <545903.rc3685870597@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3685870597
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1052,10 +1048,65 @@ Furthermore each update script will be passed the following environment variable
>  
>  > [!Note]
>  > An update script will be usually run from the root of the Nixpkgs repository, but you should not rely on that.
> -> Also note that `update.nix` executes update scripts in parallel by default, so you should avoid running `git commit` or any other commands that cannot handle that.
> +> Also note that `update.nix` executes update scripts in parallel by default, so you should avoid running `git commit` or any other commands that cannot handle that, unless the `commit` feature is set for your `updateScript` (see [update-script-supported-features][supported-features]).

This diff is just wrong.

The `commit` feature is not for `updateScript` itself to do `git commit`.  Instead, this feature is for `updateScript` to tell the `update.nix`, the updateScript runner, _how_ to do `git commit`:

- what files are changed
- what commit messages are
- how many commits to make

`update.nix`,the updateScript runner, is the one who does `git commit`.

The `updateScript` itself still should not run any commands that cannot be run parallelly.
