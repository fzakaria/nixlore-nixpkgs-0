From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Mon, 06 Oct 2025 13:24:52 +0000
Message-ID: <448952.rc2406293101@nixpkgs.nixlore.dev>
In-Reply-To: <448952.rc2405345075@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev> <448952.rc2405345075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952#discussion_r2406293101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
> @@ -5,79 +5,11 @@
> [...]
> -
> -      cp -r ../include $dev
> -
> -      runHook postInstall
> -    '';
> -  });
> -  # boring-sys expects the static libraries in build/ instead of lib/
> -  boringssl-wrapper = runCommand "boringssl-wrapper" { } ''

Starts compiling, but eventually fails with multiple errors like:
```
error[E0425]: cannot find function, tuple struct or tuple variant `SSL_set_aes_hw_override` in crate `ffi`
   --> /build/primp-0.15.0-vendor/boring2-4.15.11/src/ssl/connector.rs:282:23
    |
282 |         unsafe { ffi::SSL_set_aes_hw_override(self.as_ptr(), enable as _) }
    |                       ^^^^^^^^^^^^^^^^^^^^^^^ not found in `ffi`
```
