From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Wed, 10 Jun 2026 20:40:36 +0000
Message-ID: <453557.rc3391373281@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ce6be70e00bf@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ce6be70e00bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3391373281
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/account-utils.nix b/nixos/modules/security/account-utils.nix
> @@ -0,0 +1,38 @@
> [...]
> +    systemd.packages = [ cfg.package ];
> +    systemd.sockets.pwaccessd.wantedBy = [ "sockets.target" ];
> +    systemd.sockets.pwupdd.wantedBy = lib.optional config.users.mutableUsers "sockets.target"; # immutable users do not need password updating
> +    systemd.sockets.newidmapd.wantedBy = [ "sockets.target" ];
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    security.pam.services.pwupd-passwd = { };

```suggestion
    security.pam.services.pwupd-chsh = { };
    security.pam.services.pwupd-passwd = { };
```
in an extremely simple vm, `sudo chsh -s /run/current-system/sw/bin/fish test` fails with `security.account-utils.enable = true;` with the error message "PAM authentication failed: Authentication failure". it succeeds by adding this line, and it succeeds in a non account-utils configuration. thus, i *think* this needs to be added as a pam service (though maybe only with mutable users?) for compatibility with regular configurations. (but again, we are unfamiliar with most of this, so i might be entirely mistaken.)

i would assume the same applies to `pwupd-chfn` (as it is also in `[account utils]/lib/pam.d`), but with that we hit "Failed to parse JSON answer (result) for error 'io.systemd.Disconnected': No such device or address" with `sudo chfn -f Test test` under account-utils. i have no clue what the machinery involved here is, unfortunately, so no clue if that's normal.
