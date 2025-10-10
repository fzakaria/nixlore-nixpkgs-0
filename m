From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 06:27:54 +0000
Message-ID: <450538.rc2418630224@nixpkgs.nixlore.dev>
In-Reply-To: <450538.patch.a034f9a02c8a@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev> <450538.patch.a034f9a02c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#discussion_r2418630224
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fp/fpattern/package.nix b/pkgs/by-name/fp/fpattern/package.nix

Something seems off here.
We're copying the source and header files directly into $out/include without doing any building at all?

If that's the case, this should probably just be declared as a fetch* source in the other derivation that uses it.

If we do want to keep this as a separate derivation, then we should compile the C code and move the headers into a $dev output instead.
