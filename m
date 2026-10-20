From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.36pre20261013_a9f38ea0 -> 2.36pre20261020_f3f18483
Date: Tue, 20 Oct 2026 17:26:59 +0000
Message-ID: <576476.rc4328074850@nixpkgs.nixlore.dev>
In-Reply-To: <576476.patch.5bf62b7c5ce6@nixpkgs.nixlore.dev>
References: <576476@nixpkgs.nixlore.dev> <576476.patch.5bf62b7c5ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576476#discussion_r4328074850
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
> @@ -37,9 +37,13 @@ mkMesonExecutable (finalAttrs: {
> [...]
> -  ];
> +  excludedTestPatterns =
> +    lib.optionals (lib.versions.majorMinor version == "2.34") [
> +      "fchmodatTryNoFollow.fallbackWithoutProc"
> +    ]
> +    ++ lib.optionals (lib.versionAtLeast version "2.36pre") [
> +      "Root*"
> +    ];

@booxter :) That's what I was afraid of with the not skipping but seems painless enough.
