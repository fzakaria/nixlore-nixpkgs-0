From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: 1.36.1 -> 1.37.1
Date: Mon, 16 Mar 2026 18:45:32 +0000
Message-ID: <500212.c4069835217@nixpkgs.nixlore.dev>
In-Reply-To: <500212@nixpkgs.nixlore.dev>
References: <500212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500212#issuecomment-4069835217
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on aarch64-linux:
```
       > error[E0080]: attempt to compute `1_usize - 4_usize`, which would overflow
       >      --> /build/source/target/aarch64-unknown-linux-gnu/release/build/bch_bindgen-1f962a1c2190ca0d/out/bcachefs.rs:20962:7
       >       |
       > 20962 |     ][::std::mem::align_of::<bch_replicas_padded__bindgen_ty_1>() - 4usize];
       >       |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ evaluation of `bcachefs::_` failed here
       >
       > error[E0080]: attempt to compute `1_usize - 4_usize`, which would overflow
       >      --> /build/source/target/aarch64-unknown-linux-gnu/release/build/bch_bindgen-1f962a1c2190ca0d/out/bcachefs.rs:20974:7
       >       |
       > 20974 |     ][::std::mem::align_of::<bch_replicas_padded__bindgen_ty_2>() - 4usize];
       >       |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ evaluation of `bcachefs::_` failed here
       >
       > error[E0080]: attempt to compute `1_usize - 4_usize`, which would overflow
       >      --> /build/source/target/aarch64-unknown-linux-gnu/release/build/bch_bindgen-1f962a1c2190ca0d/out/bcachefs.rs:20986:7
       >       |
       > 20986 |     ][::std::mem::align_of::<bch_replicas_padded__bindgen_ty_3>() - 4usize];
       >       |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ evaluation of `bcachefs::_` failed here
       >
       > error[E0080]: attempt to compute `1_usize - 4_usize`, which would overflow
       >      --> /build/source/target/aarch64-unknown-linux-gnu/release/build/bch_bindgen-1f962a1c2190ca0d/out/bcachefs.rs:20998:7
       >       |
       > 20998 |     ][::std::mem::align_of::<bch_replicas_padded__bindgen_ty_4>() - 4usize];
       >       |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ evaluation of `bcachefs::_` failed here
       >
       > For more information about this error, try `rustc --explain E0080`.
       > error: could not compile `bch_bindgen` (lib) due to 4 previous errors
```
