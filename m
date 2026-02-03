From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Tue, 03 Feb 2026 00:06:14 +0000
Message-ID: <486054.rc2756531295@nixpkgs.nixlore.dev>
In-Reply-To: <486054.rc2755069179@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.rc2755069179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2756531295
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-blocklist-import.nix b/nixos/modules/services/security/crowdsec-blocklist-import.nix
> @@ -0,0 +1,275 @@
> [...]
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "${cfg.package}/bin/crowdsec-blocklist-import";
> +
> +        Environment = [
> +          "PATH=\"/run/current-system/sw/bin/\"" # use the wrapped `cscli`
> +        ];
> +

I added the code and commented it for  now because it causes `[ERROR] Cannot run 'cscli version' - check CrowdSec installation`
