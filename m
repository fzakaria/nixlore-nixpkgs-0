From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: make sshd pass GIT_PROTOCOL only to forgejo user
Date: Sat, 10 Oct 2026 19:10:37 +0000
Message-ID: <572311.rc4238859374@nixpkgs.nixlore.dev>
In-Reply-To: <572311.patch.a3de62692de0@nixpkgs.nixlore.dev>
References: <572311@nixpkgs.nixlore.dev> <572311.patch.a3de62692de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572311#discussion_r4238859374
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -801,9 +801,10 @@ in
> [...]
>      };
>  
> -    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.server.START_SSH_SERVER or false) [
> -      "GIT_PROTOCOL"
> -    ];
> +    services.openssh.extraConfig = mkIf (!cfg.settings.server.START_SSH_SERVER or false) ''
> +      Match User ${cfg.user}
> +        AcceptEnv GIT_PROTOCOL

I might be wrong here, but I think this may mess with users of `services.openssh.extraConfig`:

> [**Match**](https://man.openbsd.org/sshd_config#Match)
> Introduces a conditional block. If all of the criteria on the Match line are satisfied, the keywords on the following lines override those set in the global section of the config file, **until either another Match line or the end of the file**. If a keyword appears in multiple Match blocks that are satisfied, only the first instance of the keyword is applied.

Other NixOS module appear to work around this limitation by having a final `Match All` block to effectively reset the scope to global again:

```suggestion
      Match User ${cfg.user}
        AcceptEnv GIT_PROTOCOL
      Match All
```

At which point I am not sure if this is really worth doing at all. To me this feels more fragile than the status quo.
