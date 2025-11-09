From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 3cpio: mark broken on darwin due to upstream bug
Date: Sun, 09 Nov 2025 02:27:16 +0000
Message-ID: <459851.rc2507484118@nixpkgs.nixlore.dev>
In-Reply-To: <459851.patch.88478b7d3977@nixpkgs.nixlore.dev>
References: <459851@nixpkgs.nixlore.dev> <459851.patch.88478b7d3977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459851#discussion_r2507484118
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3cpio/package.nix b/pkgs/by-name/_3/_3cpio/package.nix
> @@ -31,5 +32,8 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.isc;
>      maintainers = [ lib.maintainers.jmbaur ];
>      mainProgram = "3cpio";
> +    # broken due to signature mismatch in libc crate on darwin:
> +    # https://github.com/rust-lang/libc/issues/4360
> +    broken = stdenv.isDarwin;

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```
