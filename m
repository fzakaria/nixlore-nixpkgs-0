From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 07:52:32 +0000
Message-ID: <574874.rc4374995883@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4374995883
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,69 +69,154 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      echo "readest: cef-dll-sys is missing from Cargo.lock" >&2
> +      exit 1
> +    fi
> +    cefMajor="''${cefVersion%%.*}"
> +    if [ "$cefMajor" != "${lib.versions.major cef-binary.version}" ]; then
> +      echo "readest: cef-dll-sys $cefVersion requires CEF $cefMajor, but cef-binary is ${cef-binary.version}" >&2
> +      exit 1
> +    fi

We can safely assume that `cef-dll-sys` will always and exist and simplify this to:

```suggestion
    # Assert that `cef-dll-sys` and `cef-binary`'s major versions are the same
    cefMajor=$(
      grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |
        sed -nE 's/^version = "([0-9]+)\..*/\1/p'
    )

    if [ "$cefMajor" != "${lib.versions.major cef-binary.version}" ]; then
      echo "readest: Cargo.lock wants CEF major '$cefMajor', but cef-binary is ${cef-binary.version}" >&2
      exit 1
    fi
```

We don't really need to check
