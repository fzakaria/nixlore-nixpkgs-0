From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 16:41:35 +0000
Message-ID: <509346.rc3101842369@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3101842369
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,407 @@
> [...]
> +            ]
> +          );
> +        in
> +        pkgs.writeShellScriptBin "linkding-manage" ''
> +          exec ${lib.getExe' config.systemd.package "systemd-run"} ${args} "$@"
> +        '';
> +
> +      commonServiceConfig = {

It's generally good practice to have a systemd service slice for services that require more than one service like this one. See #279915 for more info
```suggestion
      commonServiceConfig = {
        Slice = "system-linkding.slice";
```

The appropriate slice can be generated with the following:
```nix
systemd.slices.system-linkding = {
  description = "linkding bookmark manager System Slice";
  documentation = [ "https://linkding.link/" ];
};
```
