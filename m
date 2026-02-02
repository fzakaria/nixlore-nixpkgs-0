From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Mon, 02 Feb 2026 16:00:08 +0000
Message-ID: <486054.rc2755069179@nixpkgs.nixlore.dev>
In-Reply-To: <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2755069179
X-GitHub-Login: TornaxO7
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

Would it be possible to use `DynamicUser=true` here?
You'd mainly just need to set `User=` and `Group=`
