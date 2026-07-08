From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 08 Jul 2026 09:45:48 +0000
Message-ID: <487367.rc3542901812@nixpkgs.nixlore.dev>
In-Reply-To: <487367.patch.bd036e541728@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.patch.bd036e541728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3542901812
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/server.md b/nixos/modules/services/networking/netbird/server.md
> @@ -42,3 +43,172 @@ There are quite a few settings that need to be passed to Netbird for it to funct
> [...]
> +
> +    settings = {
> +      ProviderConfig = {
> +        Owner = {
> +          Email = "admin@example.com";
> +          Username = "admin";
> +          # Generate with: htpasswd -bnBC 10 "" 'your-password' | tr -d ':\n'
> +          Password._secret = "/run/secrets/admin-password-hash";

Two things here:

1. The key must be `Hash`, not `Password` — same bug as the derived block in `management.nix` (the value is already a bcrypt hash, per the comment). As written, copy-pasting this leaves the admin unable to log in.
2. `mkpasswd` is the more idiomatic generator for a NixOS doc than `htpasswd`: it's a small standalone package (`htpasswd` pulls in `apacheHttpd`), prints just the hash (no `tr -d ':\n'`), emits the native `$2b$` bcrypt variant, and can read the password from a prompt instead of `argv`. Its default cost is only 5, so pass `-R 10`. (`htpasswd`'s `$2y$` also works — Go's bcrypt gates on the major version only — so this is ergonomics, not a correctness fix.)

```suggestion
          # Generate with: mkpasswd -m bcrypt -R 10   (type the password when prompted)
          Hash._secret = "/run/secrets/admin-password-hash";
```

*Implemented in [`0e667c8`](https://github.com/RafaelKr/nixpkgs/commit/0e667c82c4fc873a1f1198b99c8ac74849e82637) (same commit as the `management.nix` owner fix) — cherry-pick-ready.*
