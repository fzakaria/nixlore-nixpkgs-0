From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Wed, 03 Dec 2025 01:13:37 +0000
Message-ID: <459416.c3604613264@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#issuecomment-3604613264
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 there are a few ways to make that happen:

1. Remove `patchelf` as a dependency from `arrayUtilities.getRunpathEntries`, which will break its usage in any environment which does not provide `patchelf`.
2. Ensure all CUDA redists which have stubs have a `stubs` output and do not propagate them by default. This would ensure that the dependency on the stub removal hook is only pulled in when the stubs are explicitly requested. I may have to do that for an unrelated thing.
