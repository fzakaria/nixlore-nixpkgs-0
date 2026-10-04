From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Sun, 04 Oct 2026 22:31:09 +0000
Message-ID: <565702.rc4179613910@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4179613910
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/patches/0002-Load-IndexStore-from-the-store.patch
> @@ -9,38 +9,38 @@ Subject: [PATCH 2/2] Load IndexStore from the store
> [...]
> --    try Data().write(to: binPath.appendingPathComponent("libIndexStore\(dylibSuffix)"))
> +-    try Data().write(to: binPath.appending(component: "libIndexStore\(dylibSuffix)"))
>  -    #else
> --    try Data().write(to: libPath.appendingPathComponent("libIndexStore\(dylibSuffix)"))
> +-    try Data().write(to: libPath.appending(component: "libIndexStore\(dylibSuffix)"))
>  -    #endif
> -+    try Data().write(to: URL(filePath: "@libclang@").appending(components: "lib", "libIndexStore\(dylibSuffix)"))
> ++    try Data().write(to: URL(filePath: "@libclang@").appending(components: "lib", "libIndexStore\(dylibExtension)"))

dylibExtension -> dylibSuffix?
