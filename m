From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: print error message in case of firmware mismatch
Date: Thu, 16 Jul 2026 20:56:23 +0000
Message-ID: <542691.rc3598864583@nixpkgs.nixlore.dev>
In-Reply-To: <542691.patch.3a707e29d60d@nixpkgs.nixlore.dev>
References: <542691@nixpkgs.nixlore.dev> <542691.patch.3a707e29d60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542691#discussion_r3598864583
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
> @@ -91,7 +91,7 @@ pythonPackages.buildPythonApplication rec {
>        firmware/glasgow.ihex firmware/glasgow.ihex
>  
>      # Ensure the compiled firmware is exactly the same as the one shipped in the repo.
> -    cmp -s firmware/glasgow.ihex software/glasgow/hardware/firmware.ihex
> +    cmp -s firmware/glasgow.ihex software/glasgow/hardware/firmware.ihex || echo "Firmware doesn't reproduce!" && diff software/glasgow/hardware/firmware.ihex firmware/glasgow.ihex && exit 1

A possible read of this expression, depending on operator precedence is that even if they compare it will take the && path. I think this may be what you're experiencing?

```suggestion
    if ! cmp -s firmware/glasgow.ihex software/glasgow/hardware/firmware.ihex; then
      echo >&2 "Firmware doesn't reproduce!"
      diff software/glasgow/hardware/firmware.ihex firmware/glasgow.ihex
      exit 1
    fi
```
