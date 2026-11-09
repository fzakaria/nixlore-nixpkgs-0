From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Mon, 09 Nov 2026 10:53:16 +0000
Message-ID: <552946.rc4511925891@nixpkgs.nixlore.dev>
In-Reply-To: <552946.rc4506569324@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.rc4506569324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4511925891
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,276 @@
> [...]
> +      requires = lib.optional cfg.database.createLocally "postgresql.target";
> +      wants = [ "network-online.target" ];
> +
> +      # Jellystat refuses to start when POSTGRES_PASSWORD is undefined, even
> +      # though peer authentication does not use it.
> +      environment =
> +        lib.optionalAttrs (cfg.secretFiles.POSTGRES_PASSWORD == null) { POSTGRES_PASSWORD = ""; }
> +        // lib.mapAttrs (_: toEnvValue) cfg.settings;

it ends up being much simpler. just define a default empty password, and map everything over the top. it ends up overwritten if a user actually sets `POSTGRES_PASSWORD`. I did try mergeattrs but it felt too...big (?) complicated. this seems like a much simpler solution

```nix
environment = {
  POSTGRES_PASSWORD = "";
}
// lib.mapAttrs (_: toEnvValue) cfg.settings;
```

another even simpler alternative is to just set the default value for `POSTGRES_PASSWORD` to an empty string that can be overridden, but that sort of loses the code documentation of this variable being technically required even if it is just an empty string

although, happy to hear an argumant to using just the default blank string in the options instead
