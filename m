From: "hannahfluch" <hannahfluch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkminer: fix desktop file
Date: Tue, 26 Aug 2025 19:04:27 +0000
Message-ID: <434781.rc2301885474@nixpkgs.nixlore.dev>
In-Reply-To: <434781.rc2301737256@nixpkgs.nixlore.dev>
References: <434781@nixpkgs.nixlore.dev> <434781.rc2301737256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434781#discussion_r2301885474
X-GitHub-Login: hannahfluch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
> @@ -39,6 +39,10 @@ buildDotnetModule rec {
>      # Embedded base64-encoded app icon in resx fails to parse. Delete it
>      sed -zi 's|<data name="$this.Icon".*</data>||g' NetworkMiner/NamedPipeForm.resx
>      sed -zi 's|<data name="$this.Icon".*</data>||g' NetworkMiner/UpdateCheck.resx
> +
> +    # Remove the first three (corrupted) bytes for the desktop file.
> +    tail --bytes +4 NetworkMiner/NetworkMiner.desktop > tmp
> +    mv tmp NetworkMiner/NetworkMiner.desktop

I just figured out that the "corrupted" bytes are actually a UTF Byte order mark. The dos2unix tool is already used when building the package, thus I can re-use it here to remove the mark if it exists. This prevents it from failing silently too.
