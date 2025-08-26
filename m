From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Tue, 26 Aug 2025 17:30:27 +0000
Message-ID: <431820.c3225093332@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3225093332
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc does it by basically taking the prototypes provided in the rust file i.e.
```rust
#[link(name = "exporter", kind = "raw-dylib")]
unsafe extern {
    fn some_func(i: i32);
}
```
rustc will generate its own import libraries/stubs with those prototypes, then feed them into the linker.

This feature was based upon MinGW, so it seems to be able to do it as well. I'm not sure if it is as the ld or gcc level, but it is able to do it. 


If this were to be done in LLVM, it would probably have to be done at the Clang level I would guess. Maybe LLD could do it as a more "universal" solution.
