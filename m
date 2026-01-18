From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 16:21:00 +0000
Message-ID: <481112.rc2702541889@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702541889
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -721,7 +249,7 @@ stdenv.mkDerivation rec {
>      sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
>      # just adding bash to buildInputs wasn't enough to fix the shebang
>      substituteInPlace $out/lib/grub/*/modinfo.sh \
> -      --replace ${buildPackages.bash} "/usr/bin/bash"
> +      --replace-quiet ${buildPackages.bash} "/usr/bin/bash"

`--replace-quiet` is almost never the right choice to make1.

Either a `--replace-warn` needs to be used, for things that are not necessarily present, but needs to be warnful, or here it looks like it *probably should have been* `--replace-fail`, on the assumption that all the `modinfo.sh` were made from the same template that would have the same thing to replace.
```suggestion
      --replace-fail ${buildPackages.bash} "/usr/bin/bash"
```
Note that I haven't checked this change. If it makes the build fail, you should double-check if the `--replace` is correct, what its intent was, and how to handle it now.

1: Why? Because it most likely hides the fact that a replace is incorrect, when it is. Either a replace ***must*** happen, in which case `--replace-fail` should be used, or a replace *might* happen, and a `--replace-warn` is a reminder to check things if it is surprising to see that warning.
A `--replace-quiet` will just hide the fact that a replace has not been made, even though a replace was likely intended.
