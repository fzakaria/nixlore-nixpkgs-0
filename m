From: "DeusProx" <DeusProx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 20 Sep 2026 23:22:42 +0000
Message-ID: <552103.rc4058419842@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4057950929@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4057950929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4058419842
X-GitHub-Login: DeusProx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,200 @@
> [...]
> +            # stalwart does not currently notify systemd that it has started
> +            # see https://github.com/stalwartlabs/stalwart/pull/2383
> +            ExecStartPre = shortBashScript [
> +              "until ${pkgs.curl}/bin/curl --fail ${lib.escapeShellArg cfg.url} &> /dev/null; do sleep 0.25; done"
> +            ];
> +            ExecStart = shortBashScript [
> +              "STALWART_PASSWORD=`cat $CREDENTIALS_DIRECTORY/password`"
> +              (lib.getExe pkgs.stalwart-cli)

In normal deployment you would have the right version there, wouldn't you? For the PR I just overwrote `pkgs.stalwart-cli` with `nixpkgs.overlays`.
