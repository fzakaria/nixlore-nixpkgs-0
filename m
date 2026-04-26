From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Sun, 26 Apr 2026 16:06:07 +0000
Message-ID: <510650.rc3143757668@nixpkgs.nixlore.dev>
In-Reply-To: <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev> <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#discussion_r3143757668
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nmtrust.nix b/nixos/modules/services/networking/nmtrust.nix
> @@ -0,0 +1,381 @@
> [...]
> +  dispatcherScript = pkgs.writeShellScript "nmtrust-dispatcher" ''
> +    case "$2" in
> +      up|down|vpn-up|vpn-down|connectivity-change)
> +        ${pkgs.systemd}/bin/systemd-run \
> +          --no-block \
> +          --on-active=1s \
> +          --unit=nmtrust-apply-debounce \
> +          ${pkgs.systemd}/bin/systemctl start nmtrust-apply.service \

```suggestion
          ${config.systemd.package}/bin/systemctl start nmtrust-apply.service \
```
