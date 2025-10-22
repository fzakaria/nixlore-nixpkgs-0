From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Wed, 22 Oct 2025 21:00:10 +0000
Message-ID: <449340.c3434186831@nixpkgs.nixlore.dev>
In-Reply-To: <449340@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#issuecomment-3434186831
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is python is in `nativeBuildInputs`, a lot of python packages have some sort of runnable. Python will install those runnables to use the native python. In cross, that is marked as a disallowed reference. This goes in and explicitly finds those paths and replaces them with the target python. I ran into this issue when I was trying to build my NixOS config, I use `pkgsLLVM.linux` for my kernel.
