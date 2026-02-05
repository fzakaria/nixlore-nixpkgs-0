From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Thu, 05 Feb 2026 15:25:09 +0000
Message-ID: <486054.rc2769746384@nixpkgs.nixlore.dev>
In-Reply-To: <486054.rc2754295106@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.rc2754295106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2769746384
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-blocklist-import.nix b/nixos/modules/services/security/crowdsec-blocklist-import.nix
> @@ -0,0 +1,275 @@
> [...]
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "${cfg.package}/bin/crowdsec-blocklist-import";
> +
> +        Environment = [
> +          "PATH=\"/run/current-system/sw/bin/\"" # use the wrapped `cscli`
> +        ];

Fixed it by using `script = `
