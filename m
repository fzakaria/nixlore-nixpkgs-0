From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.opencv: Fails to evaluate in nixpkgs-review with local evaluation
Date: Tue, 02 Sep 2025 19:44:05 +0000
Message-ID: <439496.c3246574107@nixpkgs.nixlore.dev>
In-Reply-To: <439496@nixpkgs.nixlore.dev>
References: <439496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439496#issuecomment-3246574107
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we need to ignore broken packages, because a lot of these have some other asserts or throws behind that, so we can't eval them.

https://github.com/nix-community/nix-eval-jobs/pull/379#issuecomment-3244806892 could help. Switching CI to `nix-eval-jobs` seams doable now, in which case we could catch each error separately - and thus also try evaluating broken packages.
