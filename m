From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add disable-hooks and enable-hooks options
Date: Fri, 16 Jan 2026 23:43:05 +0000
Message-ID: <480839.rc2700337107@nixpkgs.nixlore.dev>
In-Reply-To: <480839.patch.0420b1de9dff@nixpkgs.nixlore.dev>
References: <480839@nixpkgs.nixlore.dev> <480839.patch.0420b1de9dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480839#discussion_r2700337107
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -37,7 +39,18 @@ writeScriptBin "nvidia-cdi-generator" ''
> [...]
> +          "\\"
> +      }
> +      ${
> +        if (builtins.length enable-hooks) > 0 then
> +          lib.concatMapStringsSep "\n" (hook: "--enable-hook ${hook} \\") enable-hooks
> +        else
> +          "\\"
> +      }

I believe this simplification works:

```suggestion
      ${lib.concatMapStringsSep " \\\n" (hook: "--disable-hook ${hook}") disable-hooks} \
      ${lib.concatMapStringsSep " \\\n" (hook: "--enable-hook ${hook}") enable-hooks} \
```
