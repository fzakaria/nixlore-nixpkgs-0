From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: add optional dependencies back
Date: Fri, 19 Dec 2025 21:07:00 +0000
Message-ID: <472511.rc2636307730@nixpkgs.nixlore.dev>
In-Reply-To: <472511.patch.bec673f23351@nixpkgs.nixlore.dev>
References: <472511@nixpkgs.nixlore.dev> <472511.patch.bec673f23351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472511#discussion_r2636307730
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
> @@ -40,17 +42,18 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  configureFlags =
> +    lib.optional enableAMPL "--with-asl-lflags=-lamplsolver"
> +    ++ lib.optionals enableMUMPS [
> +      "--with-mumps-cflags=-I${lib.getDev mumps}/include/mumps_seq"
> +      "--with-mumps-lflags=-ldmumps"
> +    ]
> +    ++ lib.optional enableSPRAL "--with-spral-lflags=-lspral";

```suggestion
  configureFlags =
    lib.optionals enableMUMPS [
      "--with-mumps-cflags=-I${lib.getDev mumps}/include/mumps_seq"
      "--with-mumps-lflags=-ldmumps"
    ]
    ++ lib.optional enableAMPL "--with-asl-lflags=-lamplsolver"
    ++ lib.optional enableSPRAL "--with-spral-lflags=-lspral";
```
maybe looks better if we put mumps first?
