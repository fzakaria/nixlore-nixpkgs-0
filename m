From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Sat, 14 Nov 2026 01:04:36 +0000
Message-ID: <585360.rc4570428312@nixpkgs.nixlore.dev>
In-Reply-To: <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4570428312
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_1/package.nix b/pkgs/by-name/ga/garage_1/package.nix
> @@ -0,0 +1,7 @@
> +{ garage_2 }:
> +garage_2.override {
> +  version = "1.3.1";
> +  hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
> +  cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
> +  eol = true;
> +}

If keeping `garage_2.override` rather than a standalone `garage_1/package.nix`, forward extra `.override` arguments (like `pkgs/by-name/di/discord-canary/package.nix`), keep `platforms = lib.platforms.linux`, and re-anchor `meta.position` for `nixpkgs-update` (like `pkgs/by-name/ll/llama-cpp-vulkan/package.nix`):

```suggestion
{
  lib,
  garage_2,
  ...
}@args:

# nixpkgs-update: no auto update
(garage_2.override (
  {
    version = "1.3.1";
    hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
    cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
    eol = true;
  }
  // removeAttrs args [
    "lib"
    "garage_2"
  ]
)).overrideAttrs
  (oldAttrs: {
    meta = oldAttrs.meta // {
      # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
      inherit (oldAttrs.meta) description;
      platforms = lib.platforms.linux;
    };
  })
```
