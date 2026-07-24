From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purefetch: init at 0.2.7
Date: Fri, 24 Jul 2026 06:48:49 +0000
Message-ID: <545037.c5066962884@nixpkgs.nixlore.dev>
In-Reply-To: <545037@nixpkgs.nixlore.dev>
References: <545037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037#issuecomment-5066962884
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coolcuber Thanks for the review — fair questions, answering both.

**Maintenance:** purefetch is the fetch tool I use daily on all of my own machines (NixOS on x86_64, plus an Apple Silicon Mac), so upstream maintenance is tied to my own daily use. The repo is young, but it already has two releases: 0.2.0 shipped a full macOS port this month (direct libSystem FFI, still zero crate dependencies), with CI asserting on real output on Linux and on arm64/Intel macOS runners, tagged releases and a changelog. I intend to keep maintaining it long-term, and on the nixpkgs side the package is wired for low-friction bumps (`nix-update-script` + `versionCheckHook`, myself as maintainer).

**Adoption:** honestly stated, it's early — ~270 downloads on crates.io in its first three weeks and only a couple of GitHub stars. The audience it targets is the same broad one as fastfetch/pfetch-rs/macchina, with one specific angle: zero dependencies (no crates.io deps at all — raw syscalls on Linux, libSystem FFI on macOS) and a correspondingly small closure. I believe that niche is real, but if the consensus is that it should get more external traction first, I'm fine letting it bake upstream and coming back later.

Also fixed the `nixpkgs-vet` failure in the latest push (`__structuredAttrs = true;`).
