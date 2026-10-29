From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 29 Oct 2026 13:09:57 +0000
Message-ID: <524420.rc4412700352@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4412700352
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,145 @@
> [...]
> +          storeConfig = (pkgs.formats.yaml { }).generate "wings-config.yml" (
> +            recursiveUpdate autoConfig cfg.configuration
> +          );
> +        in
> +        {
> +          description = "Pelican Wings Daemon";
> +          after = [ "docker.service" ];
> +          requires = [ "docker.service" ];

```suggestion
          after = [ "docker.socket" ];
          requires = [ "docker.socket" ];
```
The socket can be up before the service.
This could increase the startup time a bit
