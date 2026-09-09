From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Wed, 09 Sep 2026 19:25:07 +0000
Message-ID: <552262.rc3972199623@nixpkgs.nixlore.dev>
In-Reply-To: <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3972199623
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
> +
> +  buildInputs = [
> +    libopus
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ]
> +  ++ lib.optionals withWaylandScreencast [ pipewire ];

```suggestion
  ++ lib.optionals pipewireSupport [ pipewire ];
```
