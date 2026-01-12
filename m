From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: apply patch for CVE-2026-22693
Date: Mon, 12 Jan 2026 09:10:01 +0000
Message-ID: <479165.c3737535771@nixpkgs.nixlore.dev>
In-Reply-To: <479165@nixpkgs.nixlore.dev>
References: <479165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479165#issuecomment-3737535771
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repro for the crash does not work anymore after the patch (and worked before). Tested with `lib.mesonOption "fuzzer_ldflags" "-fsanitize=address,undefined"`, adjusted `buildPhase` and adding repro.cc (+ meson target) to the source code in `patchPhase`.

`gtk3` and `gtk4` build. `gimp` is still broken due to `gjs` and `mapnik` due to other deps.
