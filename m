From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bichon: init at 0.3.7
Date: Sat, 07 Feb 2026 18:45:11 +0000
Message-ID: <485345.rc2777921749@nixpkgs.nixlore.dev>
In-Reply-To: <485345.rc2774291838@nixpkgs.nixlore.dev>
References: <485345@nixpkgs.nixlore.dev> <485345.rc2774291838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485345#discussion_r2777921749
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  });
> +
> +  preBuild = ''
> +    mkdir -p web/dist
> +    cp -r ${finalAttrs.bichon-web}/* web/dist
> +  '';
> +
> +  doCheck = false;

Tests are currently failing due to upstream issues, according to my interpretation of the results. For example, some tests currently use hardcoded absolute test input paths (of unavailable files). See here for example: https://github.com/rustmailer/bichon/blob/2295585deb2933ee312bcde523a733a472b5ac60/src/modules/imap/tests.rs#L41-L52
