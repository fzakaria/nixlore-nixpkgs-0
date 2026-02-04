From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altair: add darwin support
Date: Wed, 04 Feb 2026 23:34:16 +0000
Message-ID: <436155.rc2766412793@nixpkgs.nixlore.dev>
In-Reply-To: <436155.patch.2381bb7f8b79@nixpkgs.nixlore.dev>
References: <436155@nixpkgs.nixlore.dev> <436155.patch.2381bb7f8b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436155#discussion_r2766412793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
> @@ -1,42 +1,94 @@
> [...]
> +      kashw2
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };
> +
> +  appimageContents = appimageTools.extract {
> +    inherit pname version;
> +    src = sources.x86_64-linux;

You are missing an or throw here as otherwise eval fails with a syntax error on other platforms.
