From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdserve: init at 0.4.0
Date: Mon, 29 Sep 2025 07:16:21 +0000
Message-ID: <447058.rc2386937735@nixpkgs.nixlore.dev>
In-Reply-To: <447058.patch.85172a306bff@nixpkgs.nixlore.dev>
References: <447058@nixpkgs.nixlore.dev> <447058.patch.85172a306bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447058#discussion_r2386937735
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdserve/package.nix b/pkgs/by-name/md/mdserve/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  checkFlags =
> +    [ ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # times out on darwin in CI (can't replicate locally)
> +      "--skip test_file_modification_updates_via_websocket"
> +    ];

Concatenation with the empty list, `[]`, is a no-op. Plus, `lib.optionals` evals to an empty list when the condition is false.

```suggestion
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    # times out on darwin in CI (can't replicate locally)
    "--skip test_file_modification_updates_via_websocket"
  ];
```

Also, are you referring to Ofborg with CI?
