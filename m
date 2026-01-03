From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zfp with cuda, a dependency of freecad
Date: Sat, 03 Jan 2026 04:08:52 +0000
Message-ID: <475536.c3706675197@nixpkgs.nixlore.dev>
In-Reply-To: <475536@nixpkgs.nixlore.dev>
References: <475536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475536#issuecomment-3706675197
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the brevity, I’m away from computer.

It is incorrect to manually specify CUDA capabilities. You should use one of the attributes available through cudaPackages.flags for that.

Additionally you should use cudaPackages.backendStdenv instead of the normal stdenv if you are building with CUDA. Check config.cudaSupport to see if CUDA has been enabled.
