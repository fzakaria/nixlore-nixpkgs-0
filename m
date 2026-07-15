From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages.bintools`: `llvm-objcopy` hangs in dyld startup on aarch64-darwin
Date: Wed, 15 Jul 2026 20:38:50 +0000
Message-ID: <527614.c4985068039@nixpkgs.nixlore.dev>
In-Reply-To: <527614@nixpkgs.nixlore.dev>
References: <527614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527614#issuecomment-4985068039
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I can no longer reproduce this with the original store outputs. The same llvm-objcopy and libLLVM.dylib paths—and the same code-signature hashes—now work, so this was not fixed by rebuilding LLVM or nixpkgs.
The failure occurred on macOS 26.5, but 26.5.1 was installed shortly afterward and I did not retest between that update, 26.5.2, and 27. Other path-sensitive _dyld_start hangs observed at the time suggest a transient macOS loader/trust-policy state.

I’m closing this as no longer reproducible
