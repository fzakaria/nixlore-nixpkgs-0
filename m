From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: fix static build
Date: Mon, 12 Oct 2026 05:52:13 +0000
Message-ID: <569510.rc4245023191@nixpkgs.nixlore.dev>
In-Reply-To: <569510.rc4244078857@nixpkgs.nixlore.dev>
References: <569510@nixpkgs.nixlore.dev> <569510.rc4244078857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569510#discussion_r4245023191
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
> @@ -47,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # manpage requires building the vendored go-md2man
>    makeFlags = [
>      "bin/conmon"
> -  ];
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isStatic "DISABLE_SYSTEMD=1";

+1. With systemdMinimal left out of `buildInputs`, the Makefile's `pkg-config --exists libsystemd` check already fails. I built `pkgsStatic.conmon` with and without this flag and the binaries are byte-identical. Tying the flag to the same condition as the input keeps it explicit and covers any other platform without systemd:

```suggestion
  ++ lib.optional (!withSystemd) "DISABLE_SYSTEMD=1";
```

With the `let` binding from my other comment, drvPaths for native, musl64, aarch64 and pkgsStatic stay the same as in this PR.
