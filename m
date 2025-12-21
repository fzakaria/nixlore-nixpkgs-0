From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 01:44:28 +0000
Message-ID: <472353.rc2637485808@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637452117@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637452117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637485808
X-GitHub-Login: zSuperx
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

Yeah, I'm thinking about ways to go about this. Since you mentioned adding the `options.name` option to each of `services.bore.[local|server]`, this carries down to letting me use `genAttrs'` for the actual creation of the `systemd.services` attribute set. I like that this simplifies the code a lot, I often just forget the extent of the "standard library" of Nix. 

However, if I were to try and dedup the code by generating and processing one big list of enabled server and local attribute sets, don't I "lose" that information of where each attrSet came from?

As an example, if I do

```nix
let
  enabledServices = lib.filter (v: v.enable) ((lib.attrValues cfg.local) ++ (lib.attrValues cfg.servers)); // Extract enabled local AND server attribute sets.
in
  systemd.services = lib.genAttrs' enabledServices (value: {
        name = "bore-server-${value.name}";
        value = {
          description = "bore remote proxy service for ${value.name}";
          enable = true;
          after = [
            "network-online.target"
            "nss-lookup.target"
          ];

          requires = [
            "network-online.target"
            "nss-lookup.target"
          ];

          wantedBy = [ "multi-user.target" ];

          # Conditionally set service attributes based on whether the "current" service is a local or a server.
          environment = if isServer then {
            BORE_MIN_PORT = toString value.min-port;
            BORE_MAX_PORT = toString value.max-port;
          } else {
            # local-specific environment variables
          };
          # ...
      });
```

is there a clear-cut way to find the value of `isServer`? 

The alternative is to process `enabledServers`and `enabledLocals` separately, then merge their resulting attribute sets with `systemd.services = serverSystemdServices // localSystemdServices`. With this approach, I could factor out common things like `requires = [ ]`, `after = [ ]`, and `serviceConfig = { }` with a `let` binding and just `inherit` them from within each `genAttrs'` attribute set.

What are your thoughts on these approaches?
