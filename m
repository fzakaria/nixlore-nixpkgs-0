From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 18:21:38 +0000
Message-ID: <472353.rc2638015263@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637452117@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637452117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2638015263
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server/default.nix b/nixos/modules/services/networking/bore/server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  config =
> +    let
> +      enabledServices = lib.filterAttrs (_: v: v.enable) cfg.servers;
> +    in
> +    {
> +      systemd.services = lib.mapAttrs' (name: value: {

Looks good.

You could also use a string instead of a bool. `name` would get simpler (`name = "bore-${kind}-${attr.name}"`), but `scriptArgs` would arguably get more complex:

```nix
scriptArgs = {
  server = ''server --bind-addr="${attrValue.bind-addr}" --bind-tunnels="${attrValue.bind-tunnels}"'';
  local = ''local --local-host="${attrValue.local-host}" --port=${toString attrValue.remote-port}'';
}.${kind};
```

(here we use an attrset and attr selection to emulate a "match" or "switch" expression. can also be written as `getAttr kind {...}`)

I think the calling code would be more readable:
```nix
systemd.services =
  (lib.genAttrs' (getEnabled cfg.server) (mkBoreService "server"))
  // (lib.genAttrs' (getEnabled cfg.local) (mkBoreService "local"));
```
