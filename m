From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sun, 05 Oct 2025 23:57:10 +0000
Message-ID: <448763.rc2404733681@nixpkgs.nixlore.dev>
In-Reply-To: <448763.rc2404593548@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.rc2404593548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2404733681
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/toxvpn.nix b/nixos/modules/services/networking/toxvpn.nix
> @@ -43,20 +43,21 @@ with lib;
> [...]
> +        ExecStart =
> +          let
> +            args = lib.cli.toGNUCommandLineShell { } {
> +              i = config.services.toxvpn.localip;
> +              l = "/run/toxvpn/control";
> +              u = "toxvpn";
> +              p = config.services.toxvpn.port;
> +              a = config.services.toxvpn.auto_add_peers;

`lib.cli.toGNUCommandLine(Shell)` handles this in the exact same way that the `concatMapStringsSep` did before:

https://github.com/NixOS/nixpkgs/blob/0bcf98ab2f6f8dd664d7ea19b09bef80f1e1d044/lib/cli.nix#L92-L108
