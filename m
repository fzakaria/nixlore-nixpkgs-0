From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: add image.repart.imageSize for --size
Date: Sat, 22 Nov 2025 16:23:14 +0000
Message-ID: <463697.r3496829726@nixpkgs.nixlore.dev>
In-Reply-To: <463697@nixpkgs.nixlore.dev>
References: <463697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463697#pullrequestreview-3496829726
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Strongly against this. The `virtualisation.*` namespace should not leak at all into the image building interface. We should add an option to the image builder and then somewhere else we can set this to `virtualistion.diskSize`. I think in the normal case you want to build a minimal repart image and then wrap it into a writable qcow image. I've not yet encountered a use case for a larger than necessary raw image.

We have seen how the `qemu-vm.nix` module became hard to maintain because it's leaking abstraction layers everywhere.
