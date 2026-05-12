From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matcha: init at 0.37.0
Date: Tue, 12 May 2026 04:51:56 +0000
Message-ID: <518988.rc3223785037@nixpkgs.nixlore.dev>
In-Reply-To: <518988.patch.845ea87f82a6@nixpkgs.nixlore.dev>
References: <518988@nixpkgs.nixlore.dev> <518988.patch.845ea87f82a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518988#discussion_r3223785037
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs =
> +    lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
> +
> +  env.CGO_ENABLED = 1;

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];

  subPackages = [ "." ];

  env.CGO_ENABLED = 1;
```
Looking at the source, the additional binaries seem to be from `screenshots/cmd/...` so I'm assuming they aren't required. `subPackages = [ "." ];` ensures additional `main.go` entrypoints aren't built.
