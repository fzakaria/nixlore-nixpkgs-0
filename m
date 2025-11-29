From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nice-dcv-client: update to 2025.0.8846-1
Date: Sat, 29 Nov 2025 19:18:25 +0000
Message-ID: <465012.rc2573149819@nixpkgs.nixlore.dev>
In-Reply-To: <465012.rc2572965802@nixpkgs.nixlore.dev>
References: <465012@nixpkgs.nixlore.dev> <465012.rc2572965802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465012#discussion_r2573149819
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nice-dcv-client/package.nix b/pkgs/by-name/ni/nice-dcv-client/package.nix
> @@ -2,89 +2,119 @@
> [...]
> +
> +      mv usr/share $out/
> +      rm -rf $out/usr/share/doc
> +
> +      ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
> +
> +      # Fix the wrapper script paths.
> +      sed -i \

You can't use `git diff` in a source repo, but you can edit `dcviewer` locally, diff against the unmodified version and invoke `patch` manually here ;-)
