From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Sun, 27 Sep 2026 14:10:56 +0000
Message-ID: <567337.rc4115645487@nixpkgs.nixlore.dev>
In-Reply-To: <567337.rc4114608841@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev> <567337.rc4114608841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#discussion_r4115645487
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/check-wrapper.nix b/pkgs/by-name/tr/treefmt/check-wrapper.nix
> @@ -11,18 +12,20 @@
>    Input argument is the path to the project tree.
>  */
>  project:
> -runCommandLocal "${lib.getName wrapper}-check"
> +runCommand "${lib.getName wrapper}-check"

Discussed this in person. The missing piece of the puzzle for me was that forcing a local build means that we must fetch build-time dependencies (treefmt itself, formatters, etc) while fetching from a substituter would only fetch the empty `touch $out` output.

Since we need to fetch in either scenario, we may as well favour the lightweight option that does not fetch transitive build-time dependencies.

There's probably an argument that in normal usage those inputs should be in-store already. Or you could argue that since `project` is such a moving target, it is likely that you'll need the build-inputs almost every time anyway. However, I suppose it's reasonable for the all-inputs-unchanged scenario to avoid pulling build-inputs and rebuilding, even if that means pulling an empty installable (output) from a substituter.

Therefore, from this perspective, I can get behind this change.
