From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsc-leetcode-cli: unbreak
Date: Fri, 14 Nov 2025 03:52:41 +0000
Message-ID: <461250.rc2525658329@nixpkgs.nixlore.dev>
In-Reply-To: <461250.rc2525616777@nixpkgs.nixlore.dev>
References: <461250@nixpkgs.nixlore.dev> <461250.rc2525616777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461250#discussion_r2525658329
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vsc-leetcode-cli/package.nix b/pkgs/by-name/vs/vsc-leetcode-cli/package.nix
> @@ -19,6 +19,10 @@ buildNpmPackage {
>  
>    dontNpmBuild = true;
>  
> +  postInstall = ''
> +    find "$out/lib/node_modules" -xtype l -delete

I see your point. If this method is not robust, a sufficient workaround might be to just set `dontCheckForBrokenSymlinks = true;`, as the `discourse` package did.

https://github.com/NixOS/nixpkgs/blob/764f6a07dc0267444c63f7bcc3b5ce0b5ae6a4e2/pkgs/servers/web-apps/discourse/default.nix#L416-L418
