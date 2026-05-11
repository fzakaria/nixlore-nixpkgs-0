From: "itscrystalline" <itscrystalline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_7_0.nvidia_x11: Kernel drivers not present on latest (595.71.05)
Date: Mon, 11 May 2026 16:36:41 +0000
Message-ID: <518710.c4422719117@nixpkgs.nixlore.dev>
In-Reply-To: <518710@nixpkgs.nixlore.dev>
References: <518710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518710#issuecomment-4422719117
X-GitHub-Login: itscrystalline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears i have naively used the stable nixos module with the unstable kernel, so it wasn’t including the actual driver itself, but a stub of sorts.

blocking the stable module and importing the unstable one, alongside overlaying the new egl* packages into `pkgs` fixed the issue.
