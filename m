From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Tue, 14 Jul 2026 12:10:35 +0000
Message-ID: <541354.c4968994322@nixpkgs.nixlore.dev>
In-Reply-To: <541354@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#issuecomment-4968994322
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The rest of the config assumes that the builders have binfmt OR the foreign VM stuff is already cached (which should be true in the nixpkgs build infra most of the time) plz advise if this is sensible. But as the new qemu_test derivation is in the same PR, this might fail first.

Not really I think?

In the build-graph we have nodes with different systems, so they get scheduled to different builders.

Like, on my laptop I have an amd64 and an arm64 remote-builder configured and I could just nix-build this entire thing.
