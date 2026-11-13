From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/strings: partially apply primops
Date: Fri, 13 Nov 2026 18:34:29 +0000
Message-ID: <578148.rc4567148152@nixpkgs.nixlore.dev>
In-Reply-To: <578148.rc4567124914@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev> <578148.rc4567124914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148#discussion_r4567148152
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -563,10 +590,14 @@ rec {
> [...]
>    */
>    makeSearchPath =
> -    subDir: paths:
> -    concatStringsSep ":" (
> -      concatMap (path: if path != null then [ (path + "/" + subDir) ] else [ ]) paths
> -    );
> +    let
> +      concatColons = concatStringsSep ":";

Nevermind actually, it's not inside the function.
