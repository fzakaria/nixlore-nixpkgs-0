From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Mon, 05 Oct 2026 15:53:32 +0000
Message-ID: <565702.rc4185985671@nixpkgs.nixlore.dev>
In-Reply-To: <565702.rc4179518654@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.rc4179518654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4185985671
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
> @@ -1,84 +1,148 @@
> [...]
> +--- a/Plugins/launch-xcode/launch-xcode.swift
> ++++ b/Plugins/launch-xcode/launch-xcode.swift
> +@@ -40,7 +40,7 @@ struct LaunchXcode: CommandPlugin {
> +
> +         print("Launching Xcode...")
> +         let process = Process()
> +-        process.executableURL = URL(fileURLWithPath: "/usr/bin/open")
> ++        process.executableURL = URL(fileURLWithPath: "open")

I reverted back to substituting the paths to derivations. The patch is adapted from my Swift 6.4 work. xcbuild on Linux depends on https://github.com/NixOS/nixpkgs/pull/570554.
