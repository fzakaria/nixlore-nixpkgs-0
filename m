From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Sat, 25 Oct 2025 12:07:04 +0000
Message-ID: <439262.rc2462742168@nixpkgs.nixlore.dev>
In-Reply-To: <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev> <439262.patch.51d4e80ba38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#discussion_r2462742168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -46,31 +47,64 @@ let
> [...]
> +    '';
> +    outputHash =
> +      {
> +        x86_64-linux = "sha256-/jHcT1vpQ/2ZubUXmBxrWQHDE+xPM6lGLL+/Nq1s/fE=";
> +        aarch64-linux = "sha256-YseOwLUHeap3Yo3Gk+670NdWORsyM+i9fTWmhdWEDKc=";
> +      }
> +      .${stdenv.hostPlatform.system} or lib.fakeSha256;
> +    outputHashAlgo = "sha256";

With hash and Sri hashes we don't need this line
