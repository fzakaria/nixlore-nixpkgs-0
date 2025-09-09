From: "jmholla" <jmholla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: remove subuid/subgid ranges to fix UID allocation errors
Date: Tue, 09 Sep 2025 17:07:16 +0000
Message-ID: <437903.c3271578998@nixpkgs.nixlore.dev>
In-Reply-To: <437903@nixpkgs.nixlore.dev>
References: <437903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437903#issuecomment-3271578998
X-GitHub-Login: jmholla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just tracking down this same bug. I think it actually needs to be changed to 29000 to match the limits on users placed by [shadow.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/shadow.nix#L89-L99). I'm pretty sure the real limits of `uid_t` differ based on how the kernel is compiled (I think they can be 64 and 128 bit integers but don't quote me on this). But, the shadow.nix definitions put an even lower upper bound on what can be provisioned.
