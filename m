From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: disable removeStubsFromRunpathHook to fix import when cudaSupport is enabled
Date: Sun, 07 Dec 2025 17:07:41 +0000
Message-ID: <468659.c3622559519@nixpkgs.nixlore.dev>
In-Reply-To: <468659@nixpkgs.nixlore.dev>
References: <468659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468659#issuecomment-3622559519
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this is the wrong approach.

References to stubs should never be present in runtime binaries because they cannot and will not work. At best other runpath entries supply the full library before the stub is tried. At worst (think non-NixOS, libraries which don’t link against the driver but need the driver, or when we need to use cuda_compat) the stub file is loaded and tracking down the runtime failure becomes much more difficult.

The root of the problem is that importing the module immediately tries to dlopen a library — that should be lazy.

By disabling the hook, all that happens is that the module succeeds in immediately dlopening a library (which it shouldn’t do) corresponding to a stub library (which will never work and shouldn’t be in the closure).
