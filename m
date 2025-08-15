From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ckb: init at 0.202.0
Date: Fri, 15 Aug 2025 22:06:38 +0000
Message-ID: <430842.rc2279959565@nixpkgs.nixlore.dev>
In-Reply-To: <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
References: <430842@nixpkgs.nixlore.dev> <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430842#discussion_r2279959565
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckb/package.nix b/pkgs/by-name/ck/ckb/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "ckb";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-LE+w5RHkDk+1Zu2RZgPyHbHJ92C1oAxGEcVc3Qo2lQc=";
> +  };
> +
> +  cargoHash = "sha256-R7XV//e6n6afbad7HgwlcNwQRdO0xFZ0UGy1SU294Fs=";
> +
> +  buildFeatures = lib.optionals (stdenv.hostPlatform.isDarwin) [ "portable" ];

No need to have parens around a single value:

```suggestion
  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "portable" ];
```

Personally, I'd format this with a multiline list, in anticipation of additional build features being specified in the future:


```suggestion
  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [
    "portable"
  ];
```

But these are both nits (and/or preferences), and aren't critical.
