From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: no way to apply local patches
Date: Wed, 24 Sep 2025 21:42:43 +0000
Message-ID: <445717.c3330805774@nixpkgs.nixlore.dev>
In-Reply-To: <445717@nixpkgs.nixlore.dev>
References: <445717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445717#issuecomment-3330805774
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I did not manage `applyPatches` to get to work with `nixpkgs` as a flake input.

AFAIU `applyPatches` returns a derivation and `builtins.getFlake` can't re-import it as a flake to match original interface. Looks like the best one can do is to `import` the `applyPatch` result (and carefully apply all existing overlays) and use individual packages from it.
