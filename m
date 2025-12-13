From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Sat, 13 Dec 2025 09:13:43 +0000
Message-ID: <470084.rc2616189962@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2615407802@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2615407802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2616189962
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

No, `fetchFromGitHub` always unpacks. Makes sense, the fact it downloads a tarball (if and when it does) is an implementation detail, I guess.

I rewrote it to copy from the unpacked sources, and then remove the excluded stuff.
