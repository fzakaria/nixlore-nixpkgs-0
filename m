From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Tue, 06 Oct 2026 12:54:54 +0000
Message-ID: <565702.rc4195507047@nixpkgs.nixlore.dev>
In-Reply-To: <565702.rc4190284542@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.rc4190284542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4195507047
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
> @@ -314,8 +423,36 @@ index 02ec3dd..51629c9 100644
> [...]
> +     var stripUnsignedBinaries: Bool = false
> + 
> +     @Option(name: .customLong("strip-tool", withSingleDash: true), help: "path to strip tool; defaults to /usr/bin/strip")
> +-    var stripTool = Path("/usr/bin/strip")
> ++    var stripTool = Path("@llvm@/bin/llvm-strip")
> + 
> +     @Option(name: .customLong("strip-flags", withSingleDash: true), help: "flags to pass to strip tool; defaults to -S -no_atom_info")
> +     var stripFlags: String = "-S -no_atom_info"

Sorry. I should have checked the man page first to see if it was even supported.

I’ll remove `-no_atom_info`. `LC_ATOM_INFO` is the load command added to support mergable dylibs. Our tooling doesn’t support generating it or linking it, so I don’t think we need to worry about it.
