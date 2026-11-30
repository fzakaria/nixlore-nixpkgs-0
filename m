From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 13:06:02 +0000
Message-ID: <589464.rc4739579812@nixpkgs.nixlore.dev>
In-Reply-To: <589464.rc4738446541@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.rc4738446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4739579812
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

Looking back at the darwin docs, `darwinSdkVersion` isn't how you change the SDK version. To do that, you were right to [use `buildInputs`](https://github.com/NixOS/nixpkgs/blob/c8c425ac8c9a1b7fe78e6bedd4dff2dc167a841a/doc/stdenv/platform-notes.chapter.md#package-requires-a-non-default-sdk-or-fails-to-build-due-to-missing-frameworks-or-symbols-sec-darwin-troubleshooting-using-sdks).

> I changed it to `apple-sdk`, will see tomorrow morning if darwin build succeeds with nixpkgs-review-gha.

But this is the default, isn't it? and it's already included by darwin's stdenv ([from docs](https://github.com/NixOS/nixpkgs/blob/c8c425ac8c9a1b7fe78e6bedd4dff2dc167a841a/doc/stdenv/platform-notes.chapter.md#darwin-macos-sec-darwin)):

> - Darwin needs an SDK to build software.
  The SDK provides a default set of frameworks and libraries to build software, most of which are specific to Darwin.
  There are multiple versions of the SDK packages in Nixpkgs, but one is included by default in the `stdenv`.
  Usually, you don’t have to change or pick a different SDK. When in doubt, use the default.

So if it works, we can just remove this.
