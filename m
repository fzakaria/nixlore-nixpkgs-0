From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.4.2->1.4.5
Date: Tue, 04 Nov 2025 10:56:39 +0000
Message-ID: <456425.rc2489977745@nixpkgs.nixlore.dev>
In-Reply-To: <456425.rc2489682257@nixpkgs.nixlore.dev>
References: <456425@nixpkgs.nixlore.dev> <456425.rc2489682257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456425#discussion_r2489977745
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -137,6 +137,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ]
>    ++ lib.optional enableLiburing "io_uring";
>  
> +  # Tuwunel runs the full server as part of `cargo test`.  The problem is that the full
> +  # server tries to read `/etc/resolv.conf` and hard crashes when the file isn't present

I did not know that was a thing.  Thanks!

I think I got the tests working locally now—let's see if hydra agrees.
