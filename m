From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veloren
Date: Mon, 04 Aug 2025 21:59:53 +0000
Message-ID: <431034.c3152522794@nixpkgs.nixlore.dev>
In-Reply-To: <431034@nixpkgs.nixlore.dev>
References: <431034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431034#issuecomment-3152522794
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seams like your internet connection is the issue here. To be specific the connection to gitlab.com.
The download works for me, but the compilation fails with:
```
veloren> error[E0076]: SIMD vector's only field must be an array
veloren>     --> /build/veloren-0.16.0-vendor/vek-0.17.0/src/vec.rs:3212:13
veloren>      |
veloren> 3212 |             pub struct Vec2<T> { pub x:T, pub y:T }
veloren>      |             ^^^^^^^^^^^^^^^^^^   ------- not an array
veloren> ...
veloren> 3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
veloren>      |     ------------------------------------------------------------- in this macro invocation
veloren>      |
veloren>      = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)
veloren> 
veloren> error[E0076]: SIMD vector's only field must be an array
veloren>     --> /build/veloren-0.16.0-vendor/vek-0.17.0/src/vec.rs:3348:13
veloren>      |
veloren> 3348 |             pub struct Vec4<T> {
veloren>      |             ^^^^^^^^^^^^^^^^^^
veloren> 3349 |                 pub x:T, pub y:T, pub z:T,
veloren>      |                 ------- not an array
veloren> ...
veloren> 3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
veloren>      |     ------------------------------------------------------------- in this macro invocation
veloren>      |
veloren>      = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)
veloren> 
veloren> error[E0076]: SIMD vector's only field must be an array
veloren>     --> /build/veloren-0.16.0-vendor/vek-0.17.0/src/vec.rs:3565:13
veloren>      |
veloren> 3565 |             pub struct Extent2<T> { pub w:T, pub h:T }
veloren>      |             ^^^^^^^^^^^^^^^^^^^^^   ------- not an array
veloren> ...
veloren> 3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
veloren>      |     ------------------------------------------------------------- in this macro invocation
veloren>      |
veloren>      = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)
veloren> 
veloren> error[E0076]: SIMD vector's only field must be an array
veloren>     --> /build/veloren-0.16.0-vendor/vek-0.17.0/src/vec.rs:3589:13
veloren>      |
veloren> 3589 |             pub struct Rgba<T> { pub r:T, pub g:T, pub b:T, pub a:T }
veloren>      |             ^^^^^^^^^^^^^^^^^^   ------- not an array
veloren> ...
veloren> 3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
veloren>      |     ------------------------------------------------------------- in this macro invocation
veloren>      |
veloren>      = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)
veloren> 
veloren> error[E0076]: SIMD vector's only field must be an array
veloren>    --> /build/veloren-0.16.0-vendor/vek-0.17.0/src/quaternion.rs:132:9
veloren>     |
veloren> 132 |         pub struct Quaternion<T> { pub x: T, pub y: T, pub z: T, pub w: T }
veloren>     |         ^^^^^^^^^^^^^^^^^^^^^^^^   -------- not an array
veloren> ...
veloren> 766 |     quaternion_complete_mod!(repr_simd #[repr(simd)]);
veloren>     |     ------------------------------------------------- in this macro invocation
veloren>     |
veloren>     = note: this error originates in the macro `quaternion_complete_mod` (in Nightly builds, run with -Z macro-backtrace for more info)
veloren> 

...

For more information about this error, try `rustc --explain E0076`.
error: could not compile `vek` (lib) due to 5 previous errors

```
