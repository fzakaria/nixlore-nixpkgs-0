From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 25.9.23 -> 25.12.19
Date: Sat, 31 Jan 2026 16:25:02 +0000
Message-ID: <472578.r3732977033@nixpkgs.nixlore.dev>
In-Reply-To: <472578@nixpkgs.nixlore.dev>
References: <472578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472578#pullrequestreview-3732977033
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Summary of flatbuffers changes from 25.9.23 → 25.12.19 from looking through the commits upstream:

 - Bug fixes: Union unpacking, struct vector ordering, vtable deduplication for 64-bit buffers >2GB, Python vtables not considering object size, various language-specific fixes (Dart, TypeScript, Kotlin, Rust, Go)
 - Swift: Bumped minimum version to 5.10, added inline arrays, FlatbuffersVector now conforms to RandomAccessCollection
 - Rust: Improved code generation, fixed lifetime warning in Rust 1.89, added deser support for enum types, implemented TrustedLen for VectorIter
 - C++: Added Vector64 specialization for std::vector<bool>, added --gen-absl-hash option for structs, default vector support
 - TypeScript: Fixed reading vtable entries as uint16, JSDoc comment escaping
 - Performance: Optimized Builder startup (lazy sharedStrings, fast vtable init), optimized Offset/Pad/Prep operations
 - New features: `--file-names-only` flag, Flexbuffers WASM support
 - Breaking: Arrays of enumerations without a value for 0 are no longer valid

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
