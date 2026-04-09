From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] context7-mcp: 2.1.6 -> 2.1.7
Date: Thu, 09 Apr 2026 11:29:28 +0000
Message-ID: <507353.rc3057460109@nixpkgs.nixlore.dev>
In-Reply-To: <507353.rc3055394634@nixpkgs.nixlore.dev>
References: <507353@nixpkgs.nixlore.dev> <507353.rc3055394634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507353#discussion_r3057460109
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context7-mcp/package.nix b/pkgs/by-name/co/context7-mcp/package.nix
> @@ -92,6 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ arunoruto ];
>      mainProgram = "context7-mcp";
> -    platforms = with lib.platforms; linux ++ darwin;
> +    platforms = lib.platforms.unix;

The reason behind this is this comment: https://github.com/NixOS/nixpkgs/pull/501343#pullrequestreview-3991756680

I believed it, even tho I was a bit sceptical, since `unix` would also mean support for platforms like freebsd. I can revert it if needed.
