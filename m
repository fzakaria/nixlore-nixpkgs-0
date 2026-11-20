From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchSwiftPMDeps: support binary targets and nested local packages
Date: Fri, 20 Nov 2026 19:20:45 +0000
Message-ID: <590919.rc4646694191@nixpkgs.nixlore.dev>
In-Reply-To: <590919.patch.af5305720dd8@nixpkgs.nixlore.dev>
References: <590919@nixpkgs.nixlore.dev> <590919.patch.af5305720dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590919#discussion_r4646694191
X-GitHub-Login: reckenrode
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

Maybe I’m missing something, but I don’t see where `swift package dump-package` is being invoked in `fetchSwiftPMDeps`. `prefetch-swiftpm-deps` already has `swift` as a dependency. Shouldn’t that be sufficient?
