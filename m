From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Tue, 12 May 2026 00:39:43 +0000
Message-ID: <518405.rc3222981632@nixpkgs.nixlore.dev>
In-Reply-To: <518405.r4268361462@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev> <518405.r4268361462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3222981632
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iortcw/sp.nix b/pkgs/by-name/io/iortcw/sp.nix
> @@ -65,16 +77,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postInstall = ''
> -    for i in `find $out/opt/iortcw -maxdepth 1 -type f -executable`; do
> -      makeWrapper $i $out/bin/`basename $i` --chdir "$out/opt/iortcw"
> +    cd $out/opt/iortcw
> +
> +    for name in iowolfded iowolfsp iowolfmp; do
> +      for exe in "$name".*; do
> +        [ -e "$exe" ] || continue

In the executable-normalization loop, the condition uses `-e` and then renames the first matching `$name.*` entry. If any non-executable file ever matches that glob (e.g. a helper file or debug artifact), this would rename the wrong thing and potentially break the install. Consider filtering by executability (e.g. `-x`) before `mv`, or otherwise narrowing the match to the expected binary suffixes.
