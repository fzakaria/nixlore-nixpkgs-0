From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-classic: disable automatic updates
Date: Tue, 16 Dec 2025 07:59:05 +0000
Message-ID: <470520.rc2622204360@nixpkgs.nixlore.dev>
In-Reply-To: <470520.patch.a9a3c1de1853@nixpkgs.nixlore.dev>
References: <470520@nixpkgs.nixlore.dev> <470520.patch.a9a3c1de1853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470520#discussion_r2622204360
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -104,7 +104,10 @@ buildPythonPackage rec {
>    ];
>  
>    # Bulk updater selects wrong tag (there is no tag for this yet)
> -  passthru.skipBulkUpdate = true;
> +  passthru = {
> +    skipBulkUpdate = true;
> +    updateScript = false;

interesting, we have many instances of skipBulkUpdate, but this ( as far I can tell) first instance of `updateScript = false`

not for this PR, but maybe we should merge two flags
