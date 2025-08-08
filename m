From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Fri, 08 Aug 2025 14:14:38 +0000
Message-ID: <431963.rc2263114986@nixpkgs.nixlore.dev>
In-Reply-To: <431963@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2263114986
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/byedpi.nix b/nixos/modules/services/networking/byedpi.nix
> @@ -0,0 +1,53 @@
> [...]
> +      wantedBy = [ "default.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [
> +        "network-online.target"
> +        "nss-lookup.target"
> +      ];
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/ciadpi ${params}";

```suggestion
        ExecStart = lib.escapeShellArgs ([
          (lib.getExe cfg.package)
        ]
        ++ cfg.params);
```

example: https://github.com/NixOS/nixpkgs/blob/5f2011ddfa2f7d8038664955bad17581b6b609aa/nixos/modules/services/web-apps/whoami.nix#L44-L51
`escapeShellArgs`: https://github.com/NixOS/nixpkgs/blob/5f2011ddfa2f7d8038664955bad17581b6b609aa/lib/strings.nix#L1144-L1206
