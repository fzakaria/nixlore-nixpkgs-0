From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 17:01:27 +0000
Message-ID: <494870.rc3040593443@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040593443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
> @@ -0,0 +1,649 @@
> [...]
> +            ${mkScriptBody}
> +          '';
> +        in
> +        lib.nameValuePair (helpers.mkUnitBaseName "repository" name) {
> +          description = "Kopia repository connection for ${name}";
> +          restartIfChanged = false;
> +          wants = lib.optional needsNetwork "network-online.target";
> +          after = lib.optional needsNetwork "network-online.target";

```suggestion
          wants = lib.mkIf needsNetwork [ "network-online.target" ];
          after = lib.mkIf needsNetwork [ "network-online.target" ];
```
