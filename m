From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current state of teleport - How to proceed?
Date: Mon, 26 Oct 2026 15:51:40 +0000
Message-ID: <579289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579289
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently teleport_18 is packaged in unstable, teleport_17 is in current stable (26.05).
In the recent months I had less time for maintaining teleport which would be quite needed, as the current build process does not work with more recent versions.
There are problems with LLVM, Rust and the compilation to WASM, which surface with problems related to zstd. I have no great experience in Rust and wrapped compilers etc. in nix, so I struggled to get newer versions building. Recently, this wiki entry was published which could help in this regard: https://github.com/gyscos/zstd-rs/wiki/Compile-for-WASM#nix

However, the much bigger problem is upstream not providing source code for the most recent updates. In the last weeks the repository went very inactive. A statement in the teleport repository states that this is due to security issues and embargos due to the enterprise edition. (https://github.com/gravitational/teleport/issues/69875#issuecomment-6419965187)
As I understand it, there are vulnerabilities in our packaged teleport versions without access to patches to mitigate them.
For a often public facing service as teleport, this is more than suboptimal. Upstream recommends switching to the community edition, which uses prebuilt binaries.

I am currently in the process of phasing out teleport in my personal setup. If our derivation built with later versions as well and if upstream updates would come in regularly, I would happily maintain teleport further. The current situation makes this quite difficult to me.

So I opened this issue to 1) discuss this with the other maintainers of teleport and 2) get also opinions from other people.
What should we do? 
- Mark current packaged versions as vulnerable (even though no exact details are known)?
- Fix build problems and stick to building from source, continuing to use the open source edition (as stated in https://github.com/gravitational/teleport/issues/55157#issuecomment-2928656944)?
- Using upstream binaries, effectively switching to the community edition?

pinging all teleport maintainers: @arianvp @justinas @sigma @tomberek @techknowlogick

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579289
