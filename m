From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 08:15:36 +0000
Message-ID: <502310.rc3655453847@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3655453847
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -386,6 +386,20 @@ in
>              fi
>            done
>  
> +          ${lib.toShellVar "capabilities" (lib.mapAttrs (n: v: v.capabilities) wrappers)}
> +
> +          for name in "''${!capabilities[@]}"; do

```suggestion
         echo "OK"

         echo -n "Checking that all capabilities of all wrapped programs are valid... "

         ${lib.toShellVar "capabilities" (lib.mapAttrs (n: v: v.capabilities) wrappers)}

         for name in "''${!capabilities[@]}"; do
```

Please log about the capability check being performed. Currently this will print `Checking that Nix store paths of all wrapped programs exist... OK`, entirely omitting the fact capability strings were checked.
