From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 14:12:03 +0000
Message-ID: <456928.c3468230852@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3468230852
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexander-drabik the error log shows your system being misconfigured or using the wrong package set: `hostPlatform.system = "i686-linux"`.

@rldp @gu1u42 since #437723 CUDA packages require `config.cudaSupport` be enabled. For additional info about why it’s marked as broken, run with `--show-trace --trace-verbose`: it’ll print failed assertions immediately before the error message.

See also:

- #456510 
- #456908
