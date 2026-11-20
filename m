From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustPlatform.importCargoLock: invalid `CARGO_PKG_README` references above the sub-manifest source
Date: Fri, 20 Nov 2026 15:49:35 +0000
Message-ID: <590893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590893
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: couldn't read `/build/cargo-vendor-dir/trouble-host-0.8.0/src/../../README.md`: No such file or directory (os error 2)
 --> /build/cargo-vendor-dir/trouble-host-0.8.0/src/lib.rs:5:10
  |
5 | #![doc = include_str!(concat!("../", env!("CARGO_PKG_README")))]
  |          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```

Is this a Nixpkgs bug or a trouble one? According to this error, `CARGO_PKG_README=../README.md` which is wrong for sub-manifest packages. Have not debugged where this gets set yet.

Relevant context: https://github.com/rust-lang/cargo/issues/11597

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590893
