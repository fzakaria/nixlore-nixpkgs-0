From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Mon, 14 Sep 2026 15:06:27 +0000
Message-ID: <481862.rc4006566984@nixpkgs.nixlore.dev>
In-Reply-To: <481862.patch.8615daad62ea@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev> <481862.patch.8615daad62ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#discussion_r4006566984
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -162,16 +184,29 @@ in
> [...]
> +    };
> +
>      # PolKit rules for NixOS.
> -    environment.etc."polkit-1/rules.d/10-nixos.rules".text = ''
> -      polkit.addAdminRule(function(action, subject) {
> -        return [${lib.concatStringsSep ", " (map (i: "\"${i}\"") cfg.adminIdentities)}];
> -      });
> +    security.polkit.packages = [

```suggestion
    security.polkit.packages = [
      cfg.package.out
```

There is a bunch of polkit rules in polkit package that may make sense to move over already, though i suspect we'll have to be careful with collisions of `polkitd.conf`
