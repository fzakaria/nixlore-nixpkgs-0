From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsc-leetcode-cli: unbreak
Date: Fri, 14 Nov 2025 03:45:10 +0000
Message-ID: <461250.rc2525649984@nixpkgs.nixlore.dev>
In-Reply-To: <461250.rc2525616777@nixpkgs.nixlore.dev>
References: <461250@nixpkgs.nixlore.dev> <461250.rc2525616777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461250#discussion_r2525649984
X-GitHub-Login: Aleksanaa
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

But how are these broken symlinks generated? If we just need to remove broken symlinks, we can do it in fixup, but this is not necessarily correct
