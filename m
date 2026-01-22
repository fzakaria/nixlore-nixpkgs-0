From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Thu, 22 Jan 2026 07:54:19 +0000
Message-ID: <481927.rc2715724671@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2713006559@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2713006559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2715724671
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +                $sudo ${lib.getExe cfg.package} shell
> +            '';
> +      in
> +      lib.optionals cfg.installWrapper [ pdfding-manage ]
> +      ++ lib.optionals cfg.installTestHelpers [
> +        consume-immediate
> +        backup-immediate
> +      ];

using mkMerge for environment.systemPackages now.
