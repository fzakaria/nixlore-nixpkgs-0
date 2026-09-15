From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Tue, 15 Sep 2026 18:58:07 +0000
Message-ID: <553394.rc4019174360@nixpkgs.nixlore.dev>
In-Reply-To: <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4019174360
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,36 +117,43 @@ stdenv.mkDerivation rec {
> [...]
> +      # Given that upstream also provides public documentation,
> +      # we can disable it here.
> +      documentation = enableDocumentation;
> +
> +      rpi-awb-nn = false;
> +    }
> +    ++ [
> +      (lib.mesonBool "test" finalAttrs.finalPackage.doCheck)

Hmm...
```
libcamera> 11/83 gstreamer - libcamera:single_stream_test                   FAIL            0.21s   (exit status 255 or 0xff)
libcamera> 12/83 gstreamer - libcamera:multi_stream_test                    FAIL            0.12s   (exit status 255 or 0xff)
libcamera> 14/83 gstreamer - libcamera:memory_lifetime_test                 FAIL            5.06s   (exit status 255 or 0xff)
```

I am really looking forward to the meson est exclude feature, then we can enable tests here too
