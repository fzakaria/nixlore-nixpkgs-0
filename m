From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Tue, 30 Dec 2025 13:56:08 +0000
Message-ID: <468166.rc2653063108@nixpkgs.nixlore.dev>
In-Reply-To: <468166.rc2595233072@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.rc2595233072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2653063108
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,46 @@
> [...]
> +    enableSudoAlias = lib.mkEnableOption "make {command}`sudo` an alias to {command}`run0`.";
> +  };
> +
> +  config = {
> +    assertions = [
> +      {
> +        assertion =
> +          cfg.enableSudoAlias -> (!config.security.sudo.enable && !config.security.sudo-rs.enable);

Hmm  I don't find it nice at all.  It breaks ability for minimal NixOS modules. I can now not include just `security/run0.nix` on its own in a NixOS system as it will cause an eval error. I also need to include `security/sudo.nix` and `security/sudo-rs.nix` even though I'm not using the code at all.  This pattern contributes to not so nice NixOS eval times and very tight coupling.

Some inversion of control is much nicer here.

e.g. instead of assertions; have a global `alias` option that all three modules set.

```
security.sudo.alias =  "run0";
```

setting and then if you also enable another module it will give an eval error because both try to set the same `security.sudo.alias` option.
