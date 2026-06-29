From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove x86_64-darwin support
Date: Mon, 29 Jun 2026 12:48:07 +0000
Message-ID: <536516.rc3491794240@nixpkgs.nixlore.dev>
In-Reply-To: <536516.patch.43b49ca9888a@nixpkgs.nixlore.dev>
References: <536516@nixpkgs.nixlore.dev> <536516.patch.43b49ca9888a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536516#discussion_r3491794240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamrs/darwin.nix b/pkgs/by-name/ha/hamrs/darwin.nix
> @@ -12,17 +12,10 @@
> [...]
> -        hash = "sha256-bgWeIARE3gO5FA9MqidfXo1Wdn5wDUa/RNzZBxSKloM=";
> -      });
> +  src = fetchurl {
> +    url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${finalAttrs.version}/HAMRS-${finalAttrs.version}.dmg";
> +    hash = "sha256-IQ7r2OLwJW4auiNDddzZ99jXxrtPw3uYoGIUEHU1gtc=";
> +  };
>  
>    nativeBuildInputs = if stdenvNoCC.hostPlatform.isAarch64 then [ _7zz ] else [ undmg ];

That condition can also be cleaned up
