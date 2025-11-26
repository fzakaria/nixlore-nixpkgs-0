From: "xdevs23" <xdevs23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: use finalAttrs for overriding doInstallCheck
Date: Wed, 26 Nov 2025 23:58:18 +0000
Message-ID: <430884.c3583586178@nixpkgs.nixlore.dev>
In-Reply-To: <430884@nixpkgs.nixlore.dev>
References: <430884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430884#issuecomment-3583586178
X-GitHub-Login: xdevs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I set `doInstallCheck = false` on this package, it causes a rebuild of tpm2-tss along with systemd and all the other things and it fails to build with that exact error message:

```
error: builder for '/nix/store/0k0yy2vnva279qffwcxiypxfywrmvjbl-tpm2-tss-4.1.3.drv' failed with exit code 1;
       last 25 log lines:
       > checking for shl_load... no
       > checking for shl_load in -ldld... no
       > checking for dld_link in -ldld... no
       > checking pkg-config is at least version 0.9.0... yes
       > checking for cmocka >= 1.0... yes
       > checking for strndup... yes
       > checking for reallocarray... yes
       > checking for libcrypto >= 1.1.0... yes
       > checking for EVP_sm3 in -lcrypto... yes
       > checking for EVP_sm4_cfb128 in -lcrypto... yes
       > checking for json-c >= 0.13... yes
       > checking for libcurl... yes
       > checking for curl_url_strerror in -lcurl... yes
       > checking for uuid... yes
       > checking libtpms/tpm_library.h usability... yes
       > checking libtpms/tpm_library.h presence... yes
       > checking for libtpms/tpm_library.h... yes
       > checking for libusb-1.0... no
       > checking linux/ioctl.h usability... yes
       > checking linux/ioctl.h presence... yes
       > checking for linux/ioctl.h... yes
       > checking for libftdi... no
       > checking for libftdi1... no
       > checking for ss... no
       > configure: error: Missing required program 'ss': ensure it is installed and on PATH.
       For full logs, run:
         nix log /nix/store/0k0yy2vnva279qffwcxiypxfywrmvjbl-tpm2-tss-4.1.3.drv
```
