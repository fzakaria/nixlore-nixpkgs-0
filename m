From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager.depotdownloader: Update dotnet to 10 #593430
Date: Sat, 28 Nov 2026 23:20:09 +0000
Message-ID: <593980.rc4729212211@nixpkgs.nixlore.dev>
In-Reply-To: <593980.patch.435b27e34c53@nixpkgs.nixlore.dev>
References: <593980@nixpkgs.nixlore.dev> <593980.patch.435b27e34c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593980#discussion_r4729212211
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/depotdownloader/default.nix b/pkgs/by-name/bs/bs-manager/depotdownloader/default.nix
> @@ -16,10 +16,19 @@ buildDotnetModule {
>      hash = "sha256-qC9EakT1tu8NNwbmj7HmYgcIoEUlMRRHNGnKggVNDgk=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace global.json \
> +      --replace-fail '"version": "9.0.100"' \
> +      "\"version\": \"${dotnetCorePackages.sdk_10_0.version}\""

hm, why not use single quotes here so we don't need the ugly escape backslashes?
```suggestion
      '"version": "${dotnetCorePackages.sdk_10_0.version}"'
```
