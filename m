From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Tue, 06 Oct 2026 00:24:37 +0000
Message-ID: <565702.rc4190261102@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4190261102
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
> @@ -102,25 +109,51 @@ index d8d7ead..ea8fb21 100644
> [...]
> +--- a/Sources/SWBCore/SpecImplementations/Tools/SymlinkTool.swift
> ++++ b/Sources/SWBCore/SpecImplementations/Tools/SymlinkTool.swift
> +@@ -40,7 +40,7 @@ public final class SymlinkToolSpec : CommandLineToolSpec, SpecIdentifierType, @u
> +             toPath = destination.normalize().str
> +         }
> + 
> +-        let commandLine = ["/bin/ln", "-sfh", toPath, outputPath.str]
> ++        let commandLine = ["@coreutils@/bin/ln", "-sfh", toPath, outputPath.str]

GNU `ls` doesn't know `-h` but knows `-n` (that macOS one also knows about).
