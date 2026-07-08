From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 08 Jul 2026 09:40:04 +0000
Message-ID: <487367.rc3542864837@nixpkgs.nixlore.dev>
In-Reply-To: <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3542864837
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -126,6 +145,30 @@ let
> [...]
> +        "http://localhost:53000/"
> +        "http://localhost:54000/"
> +      ];
> +      Owner = {
> +        Email = "";
> +        Password = "";
> +        Username = "";
> +      };

The embedded IdP's owner is seeded here with a `Password` field.

The embedded IdP reads the owner's bcrypt hash from `Owner.Hash`, not `Owner.Password`. `OwnerConfig` in `management/server/idp/embedded.go` has exactly three fields — `Email`, `Hash`, `Username` (no `Password`) — and the owner is only seeded when `c.Owner.Hash != ""`, so an `Owner.Password` key is silently dropped by the JSON decoder and the admin is never created (login fails). Renaming the key to `Hash` fixes it.

**This is not version drift — `Password` has never existed.** The embedded IdP was introduced in netbird **v0.62.0** (`embedded.go` is absent in v0.61.0 and earlier), and `OwnerConfig` has used `Hash` from that first release through the current **v0.74.2**. The value the PR supplies is already a bcrypt hash (per the `htpasswd` comment), so only the key name is wrong.

Likely origin of the name: the owner is mapped into a Dex `dex.Password{ Hash: []byte(c.Owner.Hash) }` where it's consumed — the Dex *type* is named `Password`, but its credential field is `Hash`. Easy to conflate the type name with the config key.

```suggestion
      Owner = {
        Email = "";
        Hash = "";
        Username = "";
      };
```

*Implemented in [`0e667c8`](https://github.com/RafaelKr/nixpkgs/commit/0e667c82c4fc873a1f1198b99c8ac74849e82637) (with the `server.md` fix below) — cherry-pick-ready.*
