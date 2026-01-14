From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Wed, 14 Jan 2026 10:01:14 +0000
Message-ID: <479289.rc2689767570@nixpkgs.nixlore.dev>
In-Reply-To: <479289.rc2682753705@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.rc2682753705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2689767570
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix
> @@ -1,54 +1,64 @@
> [...]
>      homepage = "https://kb.nssurge.com/surge-knowledge-base/release-notes/snell";
>      license = lib.licenses.unfree;
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    platforms = lib.attrNames platformMap;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

> I don't think the structure needs to be changed now, and we can keep using `lib.attrNames`.

I’ve changed it to this format. Does this look okay?
```
platforms = lib.remove "version" (lib.attrNames sources);
```
