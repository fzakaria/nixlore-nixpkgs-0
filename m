From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Wed, 08 Apr 2026 15:30:18 +0000
Message-ID: <507754.c4207438176@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4207438176
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst Regarding the macOS stub issue — here are a few hypotheses:

**1. `ar crs` vs `libtool -static`**

These are not equivalent on macOS. `libtool -static` creates a proper static library with Apple-specific metadata, while `ar crs` creates a Unix-style archive. The macOS linker may silently ignore or mishandle an `ar`-created archive, resulting in missing symbols from the Swift bridge.

**2. `toolchain_swift_lib` path may not exist in Nix**

When `SWIFTC = "${swift}/bin/swiftc"`, this line:
```rust
let toolchain_swift_lib = Path::new(&swiftc_path)
    .parent().and_then(|p| p.parent())
    .map(|root| root.join("lib/swift/macosx"))
```
resolves to `${swift}/lib/swift/macosx`. But Nix's `swift` package may have a different directory layout than a standard Xcode toolchain. If this path doesn't exist, Swift runtime libraries won't be found during linking.

**3. The Swift bridge is only for Apple Intelligence — probably not the stub cause**

`build_apple_intelligence_bridge()` only runs on `aarch64-darwin` and is an optional feature. Even if it fails, it shouldn't cause the entire binary to be a stub.

**4. The stub is likely a `cargo-tauri` issue**

Worth checking after a build:
- Does `src-tauri/target/.../release/bundle/macos/Handy.app/Contents/MacOS/handy` exist?
- What's its file size? (the Linux binary is ~65MB)
- Does `otool -L` show proper dynamic library linkages?

Unfortunately I can't test macOS on my end, but these checks should help narrow it down.
