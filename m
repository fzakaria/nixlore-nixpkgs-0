From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 01:17:49 +0000
Message-ID: <448889.rc2404772203@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2404772203
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,452 @@
> [...]
> +
> +    downloadIPDB = lib.mkOption {
> +      description = ''
> +        Whether to download the IP info database before starting librespeed.
> +        Disable this if you want to use the Go implementation.
> +      '';
> +      default = !(cfg.secrets ? "ipinfo_api_key");
> +      defaultText = lib.literalExpression ''!(${opt.secrets} ? "ipinfo_api_key")'';

I think several of these `literalExpression`s using `opt` should be prefixed with `config.`

https://github.com/user-attachments/assets/2e2d7d3b-75b7-4539-a854-2d95305580f0
```suggestion
      defaultText = lib.literalExpression ''!(config.${opt.secrets} ? "ipinfo_api_key")'';
```
