From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 16:18:49 +0000
Message-ID: <478109.rc2879222292@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867570799@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867570799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2879222292
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
> @@ -0,0 +1,82 @@
> [...]
> +  containers = {
> +    c1 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 1 ];
> +    };
> +    c2 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 2 ];

When I disable DHCP in the container defaults I get this seemingly unrelated error:

```
 created 6409 symlinks in user environment

install-info: No such file or directory for gzip -d

error: builder for '/nix/store/i3r92k6fdy9ldga00q589a6xpi4lm1xh-system-path.drv' failed with exit code 1;

       last 2 log lines:

       > created 6409 symlinks in user environment

       > install-info: No such file or directory for gzip -d

       For full logs, run 'nix log /nix/store/i3r92k6fdy9ldga00q589a6xpi4lm1xh-system-path.drv'. 
```

We could set `documentation.info.enable = false` as a workaround. But I am still not sure exactly why this happens.

If you have a hunch on this, please enlighten me :D
