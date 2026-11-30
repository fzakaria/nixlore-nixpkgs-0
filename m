From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 11:22:01 +0000
Message-ID: <589464.rc4738446541@nixpkgs.nixlore.dev>
In-Reply-To: <589464.patch.91552e0a8a18@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.patch.91552e0a8a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4738446541
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sparta-solver/default.nix b/pkgs/development/python-modules/sparta-solver/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  build-system = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk_15
> +  ];

Perhaps we could use [`darwinSdkVersion`](https://github.com/NixOS/nixpkgs/blob/c8c425ac8c9a1b7fe78e6bedd4dff2dc167a841a/doc/stdenv/platform-notes.chapter.md#darwin-default-sdk-versions-sec-darwin-troubleshooting-darwin-defaults)?
