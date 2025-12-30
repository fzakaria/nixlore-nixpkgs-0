From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc64deployer: init at 2.20.2
Date: Tue, 30 Dec 2025 02:15:09 +0000
Message-ID: <455786.c3698082474@nixpkgs.nixlore.dev>
In-Reply-To: <455786@nixpkgs.nixlore.dev>
References: <455786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455786#issuecomment-3698082474
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455786`
Commit: [`6e0b1c1b4d8ba5c757f4667ff3345611a01d72dc`](https://github.com/NixOS/nixpkgs/commit/6e0b1c1b4d8ba5c757f4667ff3345611a01d72dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e0b1c1b4d8ba5c757f4667ff3345611a01d72dc..pull/455786/head))
Merge: [`016ef6b6a988a08d1a946c8180365d4330f47881`](https://github.com/NixOS/nixpkgs/commit/016ef6b6a988a08d1a946c8180365d4330f47881)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/20586940434

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sc64deployer

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sc64deployer

---

Error logs: `aarch64-linux`

sc64deployer
<pre>   = note: expected raw pointer `*const u8`
              found raw pointer `*const i8`
note: associated function defined here
  --&gt; /build/rustc-1.91.1-src/library/core/src/ffi/c_str.rs:255:25

error[E0308]: mismatched types
  --&gt; src/sc64/ftdi.rs:98:64
   |
98 |                 let serial = unsafe { std::ffi::CStr::from_ptr(serial.as_ptr()) }
   |                                       ------------------------ ^^^^^^^^^^^^^^^ expected `*const u8`, found `*const i8`
   |                                       |
   |                                       arguments to this function are incorrect
   |
   = note: expected raw pointer `*const u8`
              found raw pointer `*const i8`
note: associated function defined here
  --&gt; /build/rustc-1.91.1-src/library/core/src/ffi/c_str.rs:255:25

For more information about this error, try `rustc --explain E0308`.
error: could not compile `sc64deployer` (bin &quot;sc64deployer&quot;) due to 3 previous errors</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sc64deployer

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sc64deployer
