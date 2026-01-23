From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Fri, 23 Jan 2026 11:33:26 +0000
Message-ID: <480696.rc2720842976@nixpkgs.nixlore.dev>
In-Reply-To: <480696.rc2719215719@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev> <480696.rc2719215719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#discussion_r2720842976
X-GitHub-Login: ungeskriptet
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

You're right, I didn't think of this. I've refactored the module to use the index.
