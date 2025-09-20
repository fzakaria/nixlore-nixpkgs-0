From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Sat, 20 Sep 2025 15:42:35 +0000
Message-ID: <444660.rc2365688398@nixpkgs.nixlore.dev>
In-Reply-To: <444660.r3249106415@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev> <444660.r3249106415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2365688398
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
> @@ -111,31 +76,6 @@ stdenv.mkDerivation rec {
> [...]
> -    "TServerIntegrationTest"
> -    "processor"
> -    "TNonblockingServerTest"
> -    "TNonblockingSSLServerTest"
> -    "StressTest"
> -    "StressTestConcurrent"
> -    "StressTestNonBlocking"
> -  ];

Has this been tested with sandboxed Darwin? I’d be surprised if this doesn’t at least need `__darwinAllowLocalNetworking`. I’d also be hesitant about re‐enabling `concurrency_test` unless we expect it’ll perform better under load in the Hydra setting than it used to.
