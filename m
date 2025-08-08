From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Fri, 08 Aug 2025 14:37:02 +0000
Message-ID: <431811.c3168168396@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3168168396
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#432003 adds an output `dotnetCorePackages.dotnet_10.vmr.debug` which should contain debug info for `libclrjit.so` et al.

Since it's not in the binary cache, and it's unlikely to be deterministic, you'll probably have to share the corresponding debug info with the core dump, or analyse the crash yourself.

Note that if `dotnetCorePackages.dotnet_10.vmr` fails, it's going to be the runtime from `dotnetCorePackages.dotnet_10.stage0.vmr` that crashes, so you'll need to get debug info from `dotnetCorePackages.dotnet_10.stage0.vmr.debug`.

Unfortunately, I still haven't been able to reproduce this.  I'm using a consumer desktop system with a Ryzen 5900X and 32G of RAM.  Could you give more info about the systems you're reproducing this on?  It does seem to be the worker processes crashing, so maybe it's somehow related to concurrency.
