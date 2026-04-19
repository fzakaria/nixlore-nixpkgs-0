From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Sun, 19 Apr 2026 09:12:28 +0000
Message-ID: <505715.rc3106559138@nixpkgs.nixlore.dev>
In-Reply-To: <505715.rc3106430745@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.rc3106430745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3106559138
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/0003-remove-Liquid-Glass-macOS-26-API-for-SDK-14-compatib.patch b/pkgs/by-name/al/alt-tab-macos/0003-remove-Liquid-Glass-macOS-26-API-for-SDK-14-compatib.patch
> @@ -0,0 +1,94 @@
> +From a1a93b3e6d5428228f00c227f327ae43f8541511 Mon Sep 17 00:00:00 2001
> +From: nixpkgs <nix@nixpkgs>
> +Date: Wed, 1 Apr 2026 17:56:21 +0300
> +Subject: [PATCH 3/3] remove Liquid Glass (macOS 26 API) for SDK 14

I already explained this in the package.nix but to quote myself:

> apple-sdk_26 cannot be used here because swiftPackages compiles its own modules
> against apple-sdk_14; adding it to buildInputs redirects SDKROOT and breaks Swift's
> foundational modules

As well Swift 5.10, can't parse the SDK 26 C headers, they use a `_LIBC_SIZE` attribute that Swift's clang doesn't understand, so `size_t` fails to resolve and every Darwin module fails to build

You can try building alt-tab-macos with `apple-sdk_26` and without the patch and see that it won't work

_BUT_ that doesn't mean Liquid Glass itself is removed in the final build, Liquid Glass is gated by the SDK version recorded in the binary's `LC_BUILD_VERSION` load command, not by which APIs the source code references.

```
-Xlinker -platform_version -Xlinker macos -Xlinker 14.0 -Xlinker 26.0
                                                   ^min          ^sdk
```

That 26.0 tells the linker "this binary was built against SDK 26"
