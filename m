From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chipass: init at 2026.09.0
Date: Sun, 20 Sep 2026 10:17:53 +0000
Message-ID: <565190.rc4056710088@nixpkgs.nixlore.dev>
In-Reply-To: <565190.patch.33836810328d@nixpkgs.nixlore.dev>
References: <565190@nixpkgs.nixlore.dev> <565190.patch.33836810328d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565190#discussion_r4056710088
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +  checkPhase =
> +    let
> +      disabledTests = lib.concatStringsSep "|" [
> +        # flaky
> +        "cli"

Should reliably work with LANG=en_US.UTF-8, but also we should fix it upstream
