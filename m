From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Thu, 16 Apr 2026 04:08:15 +0000
Message-ID: <504538.rc3090727613@nixpkgs.nixlore.dev>
In-Reply-To: <504538.patch.37b5be744fee@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev> <504538.patch.37b5be744fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#discussion_r3090727613
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/dotnet/cross-target/default.nix b/pkgs/test/dotnet/cross-target/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    };
> +
> +in
> +map mkTest [
> +  sdk_10_0
> +  sdk_9_0
> +  sdk_8_0
> +]

All other tests in `pkgs/test/dotnet/default.nix` return derivations or attrsets. I think you want something like this?

```suggestion
lib.listToAttrs (
  map (sdk: lib.nameValuePair "sdk-${lib.versions.majorMinor sdk.version}" (mkTest sdk)) [
    sdk_10_0 sdk_9_0 sdk_8_0
  ]
)
