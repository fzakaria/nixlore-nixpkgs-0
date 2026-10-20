From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Tue, 20 Oct 2026 01:23:42 +0000
Message-ID: <574002.rc4320545089@nixpkgs.nixlore.dev>
In-Reply-To: <574002.rc4319696363@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.rc4319696363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4320545089
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
> @@ -29,6 +32,23 @@
> [...]
> +
> +  swift' = swift.override {
> +    enableRepl = false;
> +    enableSourceKitLSP = false;
> +  };
> +
> +  # FIXME: Drop once `darwin.sigtool` has a new release.
> +  sigtool = darwin.sigtool.overrideAttrs (old: {

I modified Swift Build to use `substituteInPlace` to specify the path to `codesign_allocate`. It means that Linux won’t be able to `codesign`, but it couldn’t before anyway.
