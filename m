From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] oxidized: fix ssh support
Date: Mon, 08 Sep 2025 13:13:14 +0000
Message-ID: <440925.rc2330211339@nixpkgs.nixlore.dev>
In-Reply-To: <440925.patch.ba4a63bff7ec@nixpkgs.nixlore.dev>
References: <440925@nixpkgs.nixlore.dev> <440925.patch.ba4a63bff7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440925#discussion_r2330211339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxidized/package.nix b/pkgs/by-name/ox/oxidized/package.nix
> @@ -16,14 +27,58 @@ bundlerApp {
>      "oxs"
>    ];
>  
> -  passthru.updateScript = bundlerUpdateScript "oxidized";
> +  gemConfig = {

This should not be backported as is because defaultGemConfig is not being merged here which likely causes some duplicated here. https://github.com/NixOS/nixpkgs/pull/425381#discussion_r2330209005
