From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 30 Oct 2026 16:49:39 +0000
Message-ID: <443520.rc4426155767@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2353339376@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2353339376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r4426155767
X-GitHub-Login: grische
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

@alyssais can confirm that it's not needed. 
I built it with the flag, with an invalid dummy flag and without and the resulting .ko files are identical.
