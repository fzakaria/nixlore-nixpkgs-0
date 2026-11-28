From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 17:36:13 +0000
Message-ID: <594473.rc4728131366@nixpkgs.nixlore.dev>
In-Reply-To: <594473.patch.2743f7ee0398@nixpkgs.nixlore.dev>
References: <594473@nixpkgs.nixlore.dev> <594473.patch.2743f7ee0398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594473#discussion_r4728131366
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -162,5 +162,8 @@ buildNpmPackage (finalAttrs: {
>        jlbribeiro
>      ];
>    }
> -  // lib.optionalAttrs (!webVersion) { mainProgram = "feishin"; };
> +  // lib.optionalAttrs (!webVersion) { mainProgram = "feishin"; }
> +  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && !webVersion) {
> +    mainDarwinApp = "Feishin.app";
> +  };

It seems that `meta.mainDarwinApp` is normally set on all platforms.
```suggestion
  // lib.optionalAttrs (!webVersion) {
    mainProgram = "feishin";
    mainDarwinApp = "Feishin.app";
  };
```
