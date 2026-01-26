From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rocksdict: disable testing on Darwin due to segfault
Date: Mon, 26 Jan 2026 23:08:19 +0000
Message-ID: <484194.rc2729618553@nixpkgs.nixlore.dev>
In-Reply-To: <484194.rc2729584579@nixpkgs.nixlore.dev>
References: <484194@nixpkgs.nixlore.dev> <484194.rc2729584579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484194#discussion_r2729618553
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rocksdict/default.nix b/pkgs/development/python-modules/rocksdict/default.nix
> @@ -57,6 +58,9 @@ buildPythonPackage (finalAttrs: {
>      "test"
>    ];
>  
> +  # Trace/BPT Trap 5 calling `pytest` on darwin.
> +  doCheck = (!stdenv.hostPlatform.isDarwin);

Done. I recall seeing it fail in the past without parens, but I could be mistaken.
