From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 16 Sep 2025 18:37:42 +0000
Message-ID: <443520.rc2353339376@nixpkgs.nixlore.dev>
In-Reply-To: <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2353339376
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  source = aic8800-firmware.passthru.source;
> +in
> +stdenv.mkDerivation (finalAttr: {
> +  name = "aic8800";
> +  version = source.version;
> +  src = source.src;
> +
> +  hardeningDisable = [ "pic" ];

Surprising that this is necessary given we don't use the compiler wrapper for kernel modules any more.
