From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Wed, 17 Sep 2025 23:18:16 +0000
Message-ID: <443122.c3304819964@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3304819964
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builder functions compose badly and Nixpkgs has generally moved in the direction of a single `stdenv.mkDerivation` with hooks over builder functions. The Python and Rust ones cause issues when there are mixed languages/build systems involved; I know @alyssais has expressed an intention to phase out the latter over time. Is the value this can provide over a hook sufficient to outweigh those considerations? It seems like it currently defines very little, and the PIC disabling could be bundled into a hook in `moduleBuildDependencies`.
