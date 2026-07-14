From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: odin on `aarch64-darwin`
Date: Tue, 14 Jul 2026 20:12:34 +0000
Message-ID: <541911.c4973549139@nixpkgs.nixlore.dev>
In-Reply-To: <541911@nixpkgs.nixlore.dev>
References: <541911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541911#issuecomment-4973549139
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is related to the LLVM version we use, can you try this: (I don't have a Mac to test this)

```nix
# replace your "odin" line with the following
(odin.override { llvmPackages_18 = llvmPackages_22; })
```

Although I should probably update the LLVM version regardless
