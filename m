From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textlint-rule-diacritics: unbreak
Date: Fri, 14 Nov 2025 04:53:19 +0000
Message-ID: <461245.rc2525736939@nixpkgs.nixlore.dev>
In-Reply-To: <461245.patch.5900224d37fe@nixpkgs.nixlore.dev>
References: <461245@nixpkgs.nixlore.dev> <461245.patch.5900224d37fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461245#discussion_r2525736939
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textlint-rule-diacritics/package.nix b/pkgs/by-name/te/textlint-rule-diacritics/package.nix
> @@ -21,6 +21,10 @@ buildNpmPackage rec {
>  
>    dontNpmBuild = true;
>  
> +  postInstall = ''
> +    find "$out/lib/node_modules" -xtype l -delete

I will set `dontCheckForBrokenSymlinks` here instead of removing broken symlinks

https://github.com/NixOS/nixpkgs/pull/461250#discussion_r2525658329
