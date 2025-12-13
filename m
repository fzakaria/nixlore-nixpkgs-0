From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Sat, 13 Dec 2025 09:02:42 +0000
Message-ID: <470084.rc2616186102@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2615407802@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2615407802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2616186102
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      noctalia-shell-${version}/Commons \
> +      noctalia-shell-${version}/CREDITS.md \
> +      noctalia-shell-${version}/Helpers \
> +      noctalia-shell-${version}/Modules \
> +      noctalia-shell-${version}/Services \
> +      noctalia-shell-${version}/Shaders \
> +      noctalia-shell-${version}/Widgets \
> +      noctalia-shell-${version}/shell.qml

Yes, this is what needs to be in `$out/share/noctalia-shell`. Also keep in mind that above this section there are a couple of `--exclude` options to exclude some stuff inside `Assets` and `Bin`. For me it was the easiest to construct a `tar` command line that selects what's needed and what's not, hence the tarball fetching.
Ah wait, I guess `dontUnpack` still works, even with `fetchFromGitHub`? I'll try that.
