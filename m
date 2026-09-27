From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: fix C++ standard library headers in stdenv
Date: Sun, 27 Sep 2026 16:56:27 +0000
Message-ID: <567067.c5857872944@nixpkgs.nixlore.dev>
In-Reply-To: <567067@nixpkgs.nixlore.dev>
References: <567067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567067#issuecomment-5857872944
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `libstdc++.so*`, yeah, Intel loves stone-age dependencies for some reason. Deleting it feels suboptimal for the reasons you stated. IIRC, there was a way to re-configure `autoPatchelf` such that it could e.g. only link that lib for within vtune. Having linking search only libs directly relevant to that package rather than reusing a different intel packages lib would probably be a good idea in general. Not sure how hard that is though

Then again, `libstdc++` has very good backwards-compat, so deleting it in favor of a nix-packaged one could be just fine.
