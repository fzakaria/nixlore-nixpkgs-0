From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: drop libgcrypt
Date: Wed, 16 Sep 2026 00:41:24 +0000
Message-ID: <563739.c5690283670@nixpkgs.nixlore.dev>
In-Reply-To: <563739@nixpkgs.nixlore.dev>
References: <563739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563739#issuecomment-5690283670
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For further reference, we use GnuTLS for libmicrohttpd's HTTPS suppport: 

```
checking how to find GnuTLS library... automatically
checking for gnutls... yes
checking whether GnuTLS is usable... yes
checking for gnutls_privkey_import_x509_raw()... yes
checking whether GnuTLS require libgcrypt initialisation... no
checking whether to support HTTPS... yes (using libgnutls)
```

`configure.ac`, checks if the compiling GnuTLS version requires libgcrypt initialisation: https://git.gnunet.org/gnunet/libmicrohttpd/file/configure.ac.html#l3769 , sets `mhd_cv_gcrypt_required` to a truthy value if it's required. If its falsey then it doesn't link to `libgcrypt` since it's not needed
