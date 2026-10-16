From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use chattr from e2fsprogs
Date: Fri, 16 Oct 2026 04:00:12 +0000
Message-ID: <574683.c6207769310@nixpkgs.nixlore.dev>
In-Reply-To: <574683@nixpkgs.nixlore.dev>
References: <574683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574683#issuecomment-6207769310
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing note: I ran `nix-build -A nixos-container.passthru.tests` x86_64-linux:
containers-imperative, containers-ipv4-ipv6, containers-tmpfs, containers-ephemeral and
containers-unified-hierarchy all pass, however, the test VMs have e2fsprogs installed, so they
don't reproduce the bug. 

I reproduced it and verified the fix with a VM test for extra-container that removes e2fsprogs from the system: https://github.com/extra-container/extra-container/issues/4
