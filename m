From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchSwiftPMDeps: support binary targets and nested local packages
Date: Fri, 20 Nov 2026 23:34:41 +0000
Message-ID: <590919.rc4648929751@nixpkgs.nixlore.dev>
In-Reply-To: <590919.rc4646694191@nixpkgs.nixlore.dev>
References: <590919@nixpkgs.nixlore.dev> <590919.rc4646694191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590919#discussion_r4648929751
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
> @@ -38,6 +39,8 @@ let
>          jq
>          prefetch-swiftpm-deps
>        ]
> +      # `swift package dump-package` needs the SDK on Darwin
> +      ++ lib.optional stdenvNoCC.hostPlatform.isDarwin swift

`runtimeInputs` only puts `swift` on `PATH`, but `xcrun` and the SDK come from `swift`'s propagated SDK, which only applies in `nativeBuildInputs`. I noticed that Darwin fails with `could not find executable for 'xcrun'` without this.
