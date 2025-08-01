From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Fri, 01 Aug 2025 15:24:25 +0000
Message-ID: <430136.rc2248256507@nixpkgs.nixlore.dev>
In-Reply-To: <430136.patch.8b9723146053@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev> <430136.patch.8b9723146053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#discussion_r2248256507
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conman.nix b/nixos/modules/services/misc/conman.nix
> @@ -0,0 +1,101 @@
> [...]
> +      ];
> +      environment.systemPackages = [ conmanPkg ];
> +      systemd.services.conmand = {
> +        description = "serial console management program";
> +        documentation = [ "man:conman(8)" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          ExecStart = "${conmanPkg}/bin/conmand -F -c ${configFile}";

```suggestion
          ExecStart = "${cfg.package}/bin/conmand -F -c ${configFile}";
```
