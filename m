From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Thu, 22 Jan 2026 10:26:43 +0000
Message-ID: <481927.rc2716267892@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2716267892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,482 @@
> [...]
> +      in
> +      lib.mkMerge ([
> +        [ pdfding-manage ]
> +        (lib.mkIf cfg.installTestHelpers [
> +          consume-immediate
> +          backup-immediate
> +        ])
> +      ]);

```suggestion
      lib.mkMerge [
        [ pdfding-manage ]
        (lib.mkIf cfg.installTestHelpers [
          consume-immediate
          backup-immediate
        ])
      ];
```
from the CI
