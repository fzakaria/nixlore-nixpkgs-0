From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bug: enable package tests
Date: Tue, 16 Dec 2025 08:27:34 +0000
Message-ID: <471272.rc2622287325@nixpkgs.nixlore.dev>
In-Reply-To: <471272.patch.b07524deaa62@nixpkgs.nixlore.dev>
References: <471272@nixpkgs.nixlore.dev> <471272.patch.b07524deaa62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471272#discussion_r2622287325
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
> @@ -20,7 +21,24 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  doCheck = false;
> +  nativeCheckInputs = with pkgs; [
> +    git
> +  ];

Just git. Also check if `gitMinimal` is enough
