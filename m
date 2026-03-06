From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add settings autoGenerateKeys & autoEnrollKeys
Date: Fri, 06 Mar 2026 16:41:19 +0000
Message-ID: <486777.rc2896763087@nixpkgs.nixlore.dev>
In-Reply-To: <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
References: <486777@nixpkgs.nixlore.dev> <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486777#discussion_r2896763087
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -224,16 +224,26 @@ in
> [...]
> +        description = "Generate keys automatically when none exists during bootloader installation";
> +      };
> +
> +      autoEnrollKeys = {
> +        enable = lib.mkEnableOption null // {
> +          description = "Enroll automatically generated keys";
> +        };
> +        includeMicrosoftKeys = lib.mkEnableOption null // {

I think adding a `flags` option with `["-m" "-f"]` as default would be better.
