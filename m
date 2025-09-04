From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Thu, 04 Sep 2025 18:34:00 +0000
Message-ID: <439741.c3255048097@nixpkgs.nixlore.dev>
In-Reply-To: <439741@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#issuecomment-3255048097
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh. I think that if `clangStdenv` remains a reasonable clang/llvm toolchain, the current version will still work?
> 
> I wasn't familiar with `mkLLVMPackages` before, that looks interesting. This package is a tricky one to iterate on though, as constantly rebuilding Clang can take a long time.

Yeah, it’s a pain to rebuild Clang. OTOH, splitting out the LLVM build reduces that to an extent – any changes that only affect the Cling package don’t rebuild LLVM/Clang.

The issue isn’t with `clangStdenv` per se, but with the wrapper flags. Those may need to change when we stop using the source‐based libc++ from LLVM on Darwin, for example. Using the wrappers would help avoid that.

> I'm not sure I understand what this part is doing, it looks like it's trying to pretend Cling is a compiler?
> 
> https://github.com/emilazy/nixpkgs/blob/9b370d7a3d2bdf28067bc258b50260052e242573/pkgs/by-name/cl/cling/package.nix#L87-L89

Well, it basically is a compiler – it reuses Clang’s frontend, and the flags passed along to it are very similar to the ones we pass along to Clang to get the required include directories and libraries set up. So the idea is that you can ideally use the same wrapper to get the flags you need, and remove the platform‐specific logic and complexity that currently has to live in the Cling derivation. (The rename to `clang++` when passing it to the wrapper is because it somewhat unfortunately assumes that anything which `isClang` has its executables named that way, and I didn’t want to block on changing the wrapper in ways that would cause a mass rebuild.)

Unfortunately… Cling’s insistence on trying to find header include paths however it can, and weird Cling behaviour that seems buggy to me, got in the way of making this work totally smoothly before seeing that you were also working on the update :) It would also require some adaptation to work with `xeus-cling`, I presume. But it would generally be a better path if it can be made to work, I think.

All that said, this PR currently works and mine certainly doesn’t, and I’m very happy to merge in the current state :) Thanks for working on this!
