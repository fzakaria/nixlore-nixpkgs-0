From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtubedr: init at 2.10.6
Date: Sun, 28 Jun 2026 23:48:54 +0000
Message-ID: <536072.rc3488732203@nixpkgs.nixlore.dev>
In-Reply-To: <536072.patch.037f2048c049@nixpkgs.nixlore.dev>
References: <536072@nixpkgs.nixlore.dev> <536072.patch.037f2048c049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536072#discussion_r3488732203
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/youtubedr/package.nix b/pkgs/by-name/yo/youtubedr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  vendorHash = "sha256-DIdDDS8U4UR3ZPmwqrhsOfejUJ4UHmwcr4JCpjkwOzs=";
> +
> +  checkFlags = [
> +    "-skip=${lib.concatStringsSep "|" disabledTests}"
> +  ];
> +

can you add versionCheckHook? you may have to set the version in `ldflags`. see `vespa-cli` for an example https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vespa-cli/package.nix#L31

https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
