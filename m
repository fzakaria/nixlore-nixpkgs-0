From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swiftPackages.sourcekit-lsp: can't expand macros
Date: Thu, 10 Dec 2026 21:39:52 +0000
Message-ID: <598930.c7601388367@nixpkgs.nixlore.dev>
In-Reply-To: <598930@nixpkgs.nixlore.dev>
References: <598930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598930#issuecomment-7601388367
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does [#593408](https://github.com/NixOS/nixpkgs/pull/593408) resolve your issue?

Unfortunately no, even with that applied I'm still running into the same error. If it's helpful:

Opus 5.5 Diagnosis
Cause (found with LD_DEBUG): two different libSwiftSyntax.so files share one soname.
The sourcekit-lsp binary is dynamically linked to swiftPackages.swift-syntax's libSwiftSyntax.so. That library has only plain SwiftSyntax symbols, and it loads when sourcekit-lsp starts.
Later, sourcekitd loads swiftc's [lib/swift/host/libSwiftInProcPluginServer.so](https://github.com/NixOS/nixpkgs/issues/lib/swift/host/libSwiftInProcPluginServer.so). Its libSwiftIfConfig.so needs libSwiftSyntax.so, and the loader reuses the copy that's already loaded.
swiftc's own [host/libSwiftSyntax.so](https://github.com/NixOS/nixpkgs/issues/host/libSwiftSyntax.so) has only CompilerSwiftSyntax-mangled symbols (33,881 of them, and no plain ones), so the lookup fails.

swift build and swiftc never load the swift-syntax package's library, which is why they work. A fix would need to stop the two libraries colliding: for example, link swift-syntax statically into sourcekit-lsp (as upstream toolchains do), or give swiftc's host libraries their own names.
