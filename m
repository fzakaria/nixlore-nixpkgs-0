From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Tue, 25 Aug 2026 13:38:57 +0000
Message-ID: <552262.rc3853544597@nixpkgs.nixlore.dev>
In-Reply-To: <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3853544597
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
> +
> +  buildInputs = [
> +    libopus
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ]
> +  ++ lib.optionals withWaylandScreencast [ pipewire ];

If removing this argument, pipewire will need to be gated to linux only.
