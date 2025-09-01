From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: work around content-addressed output path shenanigans
Date: Mon, 01 Sep 2025 13:07:04 +0000
Message-ID: <439003.r3173579512@nixpkgs.nixlore.dev>
In-Reply-To: <439003@nixpkgs.nixlore.dev>
References: <439003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439003#pullrequestreview-3173579512
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's fix this in the `rocmModules` definition. Much of what I read in `pkgs/development/rocm-modules/6/llvm/default.nix` makes me believe that https://github.com/NixOS/nixpkgs/pull/421201 ought to be merged. Since this is all code within Nixpkgs, surely we can concoct a better interface between the LLVM derivations and the ROCm transformations on them than observing the store paths. Turning off content-addressed derivation support for `replaceVars` instead seems backwards to me.
