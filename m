From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readium: init at 0.10.1
Date: Sat, 01 Aug 2026 01:50:40 +0000
Message-ID: <546525.rc3694288626@nixpkgs.nixlore.dev>
In-Reply-To: <546525.patch.e3da729836e8@nixpkgs.nixlore.dev>
References: <546525@nixpkgs.nixlore.dev> <546525.patch.e3da729836e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546525#discussion_r3694288626
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readium/package.nix b/pkgs/by-name/re/readium/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    substituteInPlace ./internal/version/version.go \
> +      --replace-fail 'var Version = "unknown"' 'var Version = "v${finalAttrs.version}"' \
> +  '';
> +
> +  postInstall = "mv $out/bin/cmd $out/bin/readium";
> +
> +  meta = {
> +    description = "Multi command utility for easily interacting with publication files.";

The project maintains changelog file so you may want to add it as `meta.changelog` here: https://github.com/readium/cli/blob/develop/CHANGELOG.MD

Also, description should not end with a dot. And I find the short description blurb from upstream github repo - `A CLI utility with support for a wide range of commands for ebooks, comics and audiobooks` - a bit more informative than "publication files". It's also more searchable.
