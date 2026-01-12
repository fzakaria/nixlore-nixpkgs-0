From: "byteforge38" <byteforge38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config: add replaceStdenv, cudaCapabilities, cudaForwardCompat options
Date: Mon, 12 Jan 2026 20:53:35 +0000
Message-ID: <479234.c3740444296@nixpkgs.nixlore.dev>
In-Reply-To: <479234@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234#issuecomment-3740444296
X-GitHub-Login: byteforge38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up! I took a look at #330753 — the issue there was that the declared defaults didn't match the existing fallback values, which broke the `or` pattern.

In this PR, I made sure to align the defaults with what the code already expects: `[]` for cudaCapabilities, `true` for cudaForwardCompat, and `null` for replaceStdenv. I also updated the check in `pkgs/stdenv/default.nix` from `config ? replaceStdenv` to `(config.replaceStdenv or null) != null` to handle the declared-but-null case.

Verified with `nix-build -A tests.config` and everything passes.
