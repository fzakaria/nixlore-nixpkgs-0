From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Tue, 14 Apr 2026 11:41:13 +0000
Message-ID: <508844.rc3079152285@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3079152285
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,447 @@
> [...]
> +
> +        systemd.services.inventree-static = {
> +          description = "Inventree static migration";
> +          wantedBy = [ "inventree.target" ];
> +          partOf = [ "inventree.target" ];
> +          before = [ "inventree-server.service" ];
> +          environment = cfg.settings;
> +          serviceConfig = {

```suggestion
          serviceConfig = {
            Type = "oneshot";
```

Set type to oneshot, otherwise `before = [ "inventree-server.service" ];` won't work as intended (without this `inventree-server.service` will start while `inventree-static.service` is still running).
