From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: fix build failure
Date: Sun, 25 Oct 2026 23:26:30 +0000
Message-ID: <576039.c6404868636@nixpkgs.nixlore.dev>
In-Reply-To: <576039@nixpkgs.nixlore.dev>
References: <576039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576039#issuecomment-6404868636
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GZGavinZhao @anund Thanks for looking into it. i had it fixed with an override that patched in the additions (in this PR). 

it was simple bc:

- only Blender relies on `hiprt` in `nixpkgs`. nothing internal to ROCM does
- i symlink join ROCM into `/opt/rocm` and usually allow applications to discover ROCM requirements this way

It just occasionally catches me off guard on updates. Usually it's a python failure. I understand it takes a lot of effort to maintain ROCM across nixpkgs.

in a former life, it was difficult for me to discover these interdependencies for rocm & my distro's system dependencies. with nix, it's much easier for me to see how it all fits together.

This chart in this blog also helped a ton, but it's a bit dated: [Installing ROCm from source with Spack](https://rocm.blogs.amd.com/software-tools-optimization/spack-installation/README.html)

I still don't know how to contribute. nixpkgs moves to fast and searching in magit is um.... not something that single-threaded emacs handles well
