From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use llvmPackages_23
Date: Sun, 25 Oct 2026 22:55:08 +0000
Message-ID: <578990.c6404553052@nixpkgs.nixlore.dev>
In-Reply-To: <578990@nixpkgs.nixlore.dev>
References: <578990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578990#issuecomment-6404553052
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same sort of error, yes. The top of the file I edited (`pkgs/development/compilers/rust/1_99.nix`) says that "[t]he LLVM version used for building should match with rust upstream", so the idea that it shouldn't surprises me. ([Upstream says that](https://rustc-dev-guide.rust-lang.org/backend/updating-llvm.html) "[t]he latest released major version [of LLVM] is always supported. The one or two preceding major versions are usually supported in the sense that they are expected to build successfully and pass most tests. However, fixes for miscompilations often do not get backported to past LLVM versions, so using rustc with older versions of LLVM comes with an increased risk of soundness bugs. We strongly recommend using the latest version of LLVM."; I presume that this means the latest version of LLVM at the time of the compiler's release (as opposed to subsequently released LLVM versions).)

If the bump were imminent, I could be persuaded to go with that instead (although I'd still argue against it, as I dont think there's a guarantee rustc would work with newer LLVM versions than it supports). But it isn't (and seemingly won't happen soon), so I think we should fix this now.

Regarding the reasoning for rust using our default version of LLVM, I don't see a reason presented [here](https://github.com/NixOS/nixpkgs/pull/407738#discussion_r2326686420), at least. Perhaps @alyssais remembers?
