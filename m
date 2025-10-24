From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.5.6 -> 2.5.7
Date: Fri, 24 Oct 2025 13:35:38 +0000
Message-ID: <455217.rc2460508975@nixpkgs.nixlore.dev>
In-Reply-To: <455217.patch.514f43f77c26@nixpkgs.nixlore.dev>
References: <455217@nixpkgs.nixlore.dev> <455217.patch.514f43f77c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455217#discussion_r2460508975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      for s in $out/lib/systemd/user/onedrive.service $out/lib/systemd/system/onedrive@.service; do
>        substituteInPlace $s \
> -        --replace-fail "/usr/bin/sleep" "${coreutils}/bin/sleep"
> +        --replace-fail "/bin/sh -c 'sleep 15'" "${coreutils}/bin/sleep 15"
>      done

```suggestion
    substituteInPlace $out/lib/systemd/user/onedrive.service $out/lib/systemd/system/onedrive@.service \
      --replace-fail "/bin/sh -c 'sleep 15'" "${coreutils}/bin/sleep 15"
```
