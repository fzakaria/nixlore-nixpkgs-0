From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] rke2_1_31: mark as vulnerable due to EOL
Date: Wed, 10 Dec 2025 13:49:24 +0000
Message-ID: <469588.rc2606737207@nixpkgs.nixlore.dev>
In-Reply-To: <469588.patch.679c272e0657@nixpkgs.nixlore.dev>
References: <469588@nixpkgs.nixlore.dev> <469588.patch.679c272e0657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469588#discussion_r2606737207
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -5,15 +5,19 @@ let
> [...]
> +        updateScript = [
> +          ./update-script.sh
> +          "31"
> +        ];
> +      }
> +    ) extraArgs).overrideAttrs
> +      {
> +        meta.knownVulnerabilities = [ "rke2_1_31 has reached end-of-life" ];

```suggestion
        meta.knownVulnerabilities = [ "rke2_1_31 has reached end-of-life on 2025-11-11" ];
```
I think we should still include the date as with 1.30 and earlier, how long ago a release went EOL is pretty useful for determining how likely it is to be compromised
