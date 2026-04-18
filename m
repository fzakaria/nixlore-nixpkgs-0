From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.2.0 -> 2.3.0
Date: Sat, 18 Apr 2026 21:07:00 +0000
Message-ID: <510680.rc3105835176@nixpkgs.nixlore.dev>
In-Reply-To: <510680.patch.1339fb9d7de2@nixpkgs.nixlore.dev>
References: <510680@nixpkgs.nixlore.dev> <510680.patch.1339fb9d7de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510680#discussion_r3105835176
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -64,6 +67,13 @@ let
>          "telemetry-otlp"
>        ];
>  
> +      postInstall = lib.optionalString (lib.versionAtLeast version "2.3.0") ''

```suggestion
      postInstall = lib.optionalString ((lib.versionAtLeast version "2.3.0") and (stdenv.buildPlatform.canExecute stdenv.hostPlatform)) ''
```

So cross builds won't fail.
