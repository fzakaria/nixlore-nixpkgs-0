From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: 0.20260803.0 -> 0.20260929.0
Date: Fri, 02 Oct 2026 08:00:38 +0000
Message-ID: <569339.c5947816140@nixpkgs.nixlore.dev>
In-Reply-To: <569339@nixpkgs.nixlore.dev>
References: <569339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569339#issuecomment-5947816140
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the trusttunnel-endpoint cargo patch, we'd have to remove even more curve references by hand, so bumping likely is the less painful solution (and I have already opened an upstream PR at https://github.com/TrustTunnel/TrustTunnel/pull/155)

```
       > error[E0425]: cannot find value `SSL_CURVE_X25519_KYBER768_DRAFT00` in crate `ffi`
       >    --> /build/trusttunnel-endpoint-1.1.0-vendor/source-registry-0/boring-4.22.0/src/ssl/mod.rs:724:23
       >     |
       > 724 |         SslCurve(ffi::SSL_CURVE_X25519_KYBER768_DRAFT00 as _);
       >     |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in `ffi`
       >
       > error[E0531]: cannot find unit struct, unit variant or constant `SSL_CURVE_X25519_KYBER768_DRAFT00` in crate `ffi`
       >    --> /build/trusttunnel-endpoint-1.1.0-vendor/source-registry-0/boring-4.22.0/src/ssl/mod.rs:783:18
       >     |
       > 783 |             ffi::SSL_CURVE_X25519_KYBER768_DRAFT00 => Some(ffi::NID_X25519Kyber768Draft00),
       >     |                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in `ffi`
       >
```
