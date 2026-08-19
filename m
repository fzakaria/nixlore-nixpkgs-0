From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Wed, 19 Aug 2026 21:09:02 +0000
Message-ID: <504200.rc3816733285@nixpkgs.nixlore.dev>
In-Reply-To: <504200.rc3811843815@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.rc3811843815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3816733285
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,809 @@
> [...]
> +          pkgs.linkFarm "bulwark-admin-config-dir" (
> +            {
> +              "config.json" = format.generate "config.json" (
> +                lib.mapAttrs'
> +                  (
> +                    name: value:
> +                    if name == "jmapServers" then
> +                      flattenAttrSet name "id" value

I think it is needed because the JSON should look like this
```json
jmapServers: [
    {
        "id": "example.com",
        "label": "xyz"
    }
]
```

but the config looks like this
```nix
jmapServer = {
    "example.com" = {
        label = "xyz";
    };
};
```

So I need to put the server id inside the object,
