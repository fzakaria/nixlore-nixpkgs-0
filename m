From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: 0.20261020.0 -> 0.20261105.0
Date: Fri, 06 Nov 2026 13:26:17 +0000
Message-ID: <583804.c6685908873@nixpkgs.nixlore.dev>
In-Reply-To: <583804@nixpkgs.nixlore.dev>
References: <583804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583804#issuecomment-6685908873
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure in Rust packages (libsignal, trusttunnel) seems to be related to https://github.com/google/boringssl/commit/77cb16a15b27beefab1e1284064a4d99895ef230

```
libsignal-node> error[E0425]: cannot find function, tuple struct or tuple variant `SHA224` in crate `ffi`
libsignal-node>   --> /build/libsignal-node-0.105.0-vendor/source-git-0/boring-5.2.0/src/sha.rs:72:14
libsignal-node>    |
libsignal-node> 72 |         ffi::SHA224(data.as_ptr(), data.len(), hash.as_mut_ptr().cast());
libsignal-node>    |              ^^^^^^ not found in `ffi`
libsignal-node> error[E0425]: cannot find function, tuple struct or tuple variant `SHA256` in crate `ffi`
libsignal-node>   --> /build/libsignal-node-0.105.0-vendor/source-git-0/boring-5.2.0/src/sha.rs:83:14
libsignal-node>    |
libsignal-node> 83 |         ffi::SHA256(data.as_ptr(), data.len(), hash.as_mut_ptr().cast());
libsignal-node>    |              ^^^^^^ not found in `ffi`
libsignal-node> error[E0425]: cannot find function, tuple struct or tuple variant `SHA384` in crate `ffi`
libsignal-node>   --> /build/libsignal-node-0.105.0-vendor/source-git-0/boring-5.2.0/src/sha.rs:94:14
libsignal-node>    |
libsignal-node> 94 |         ffi::SHA384(data.as_ptr(), data.len(), hash.as_mut_ptr().cast());
libsignal-node>    |              ^^^^^^ not found in `ffi`
```
