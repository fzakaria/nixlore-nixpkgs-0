From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: only require kvm system features when forceAccel is set
Date: Tue, 26 May 2026 09:20:11 +0000
Message-ID: <524345.c4542735206@nixpkgs.nixlore.dev>
In-Reply-To: <524345@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345#issuecomment-4542735206
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense but may lead tests to be scheduled on non-kvm hardware and be really slow (in both nix community build infra and companies).

Not sure if setting the forceAccel bit to true might mitigate that (so doing what we're doing in this PR plus setting forceAccel to true by default). I think the use case of wanting to use qemu without KVM is relatively rare, so people could still switch that off.

Thoughts on this? @Ma27 @jfly
