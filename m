From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:42:25 +0000
Message-ID: <574069.rc4326981599@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326981599
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fluxer/gateway.nix b/nixos/modules/services/networking/fluxer/gateway.nix
> @@ -0,0 +1,63 @@
> [...]
> +          environment = {
> +            RELX_OUT_FILE_PATH = "/run/fluxer/gateway";
> +          }
> +          // settingsToEnvVars cfg.gateway.settings;
> +
> +          script = ''
> +            set -u
> +            export PATH=$PATH:${pkgs.gawk}/bin:${pkgs.gnugrep}/bin:${pkgs.coreutils}/bin

This should happen package-side.
