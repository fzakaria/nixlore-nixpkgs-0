From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] verible: fix build on aarch64-darwin
Date: Tue, 20 Oct 2026 01:17:55 +0000
Message-ID: <575419.c6281047581@nixpkgs.nixlore.dev>
In-Reply-To: <575419@nixpkgs.nixlore.dev>
References: <575419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575419#issuecomment-6281047581
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds this is the [same sandboxing issue](https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-5205845868) that surfaced on the original PR, it is fixed by running `nixpkgs-review pr 575419 --build-args '--option sandbox false'` instead.

I think I meant to add `__noChroot = stdenv.hostPlatform.isDarwin;` but forgot to do so in the original PR.
