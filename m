From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Fri, 23 Jan 2026 01:10:15 +0000
Message-ID: <480696.rc2719215719@nixpkgs.nixlore.dev>
In-Reply-To: <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev> <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#discussion_r2719215719
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
> @@ -0,0 +1,179 @@
> [...]
> +                  lib.filterAttrs (n: v: n != "RegistrationOIDC" || v != [ ]) cfg.settings
> +                else
> +                  lib.recursiveUpdate cfg.settings {
> +                    RegistrationOIDC = map (
> +                      x:
> +                      if lib.hasAttr "ClientSecretFile" (filterAttrs x) then
> +                        lib.recursiveUpdate (filterAttrs x) {
> +                          ClientSecretFile = "$CREDENTIALS_DIRECTORY/${x.Name}";

This is awesome and IMO better than `settingsFile`, but this will fail if the OIDC provider name has a space (or other special character) with:

```
Jan 22 20:07:49 hostname systemd-executor[73936]: Failed to deserialize: Invalid argument
```

We could hash the name or use the index of the OIDC provider in the list.
