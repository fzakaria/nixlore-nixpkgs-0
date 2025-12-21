From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 03:27:15 +0000
Message-ID: <472353.rc2637519206@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637452117@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637452117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637519206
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

After a bit of thinking, I realized I could do the following instead:
```nix
config = 
  let
    mkBoreService = isServer: attrValue: {
      name = "bore-${if isServer then "server" else "local"}-${attrValue.name}";
      value = {
        # common stuff here...

        environment =
          if isServer then
            {
              BORE_MIN_PORT = toString attrValue.min-port;
              BORE_MAX_PORT = toString attrValue.max-port;
            }
          else
            {
              BORE_SERVER = attrValue.to;
              BORE_LOCAL_PORT = toString attrValue.local-port;
            };
  
        script = ''
          ${optionalString (
            attrValue.secretFile != null
          ) ''export BORE_SECRET="$(<${attrValue.secretFile})"''}
  
          ${lib.getExe' cfg.package "bore"}"
        '';
  
        scriptArgs =
          if isServer then
            ''server --bind-addr="${attrValue.bind-addr}" --bind-tunnels="${attrValue.bind-tunnels}"''
          else
            ''local --local-host="${attrValue.local-host}" --port=${toString attrValue.remote-port}'';
      };
    };
  in
{
  systemd.services =
  (lib.genAttrs' (getEnabled cfg.server) (mkBoreService true))
  // (lib.genAttrs' (getEnabled cfg.local) (mkBoreService false));
};
```
After some naive testing, this seems to work perfectly fine, but I will apply the rest of your feedback and run everything through the nixos tests before committing again.
