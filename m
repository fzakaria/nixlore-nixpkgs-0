From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Thu, 28 May 2026 08:40:05 +0000
Message-ID: <512018.r4378637459@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#pullrequestreview-4378637459
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use remote sudo for rebuilds anymore, i decided root ssh with a hardware-backed key is more secure anyways. So can't really test that part.

I did however poke a bunch at `polkit-stdin-agent`, which is incredibly useful for testing polkit things (`run0`, `pkexec`, `systemd-run` and adjacent) in non-interactive VM tests. That alone is an incredible addition, valuable on its own. It may even make sense to backport that one...

I started a VM test on aarch64-linux, but that one is painfully slow on my underpowered builder.
