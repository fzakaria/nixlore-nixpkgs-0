From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Mon, 27 Jul 2026 21:16:35 +0000
Message-ID: <541813.c5096910450@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5096910450
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced that add a builder for each potential language is really a good way of do thing. Really the only thing that is unique to Navidrome is the installPhase. I have a patch set (I didn't know this PR existed) with the goal of adding the lyrics plugin as well:

1. Basically just clean up the Go builder 
https://github.com/NixOS/nixpkgs/compare/master...RossSmyth:nixpkgs:navidromeplugins-make-installphase-use-the-patched-source/zpqquklyloqo
2. https://github.com/RossSmyth/nixpkgs/compare/RossSmyth:nixpkgs:navidromeplugins-make-installphase-use-the-patched-source/zpqquklyloqo...RossSmyth:nixpkgs:nixos-navidrome-adapt-to-new-plugin-options/zkksrlwytmym
Migrate to using `pkgsCross.wasi32` rather than trying to force `x86_64-linux`'s stdenv to build wasi products. Trying to force stdenv to target platforms it's not made to target is a bad idea, and we really shouldn't do it. This is the same strategy used in #534687. And note: this doesn't actually eval a second package set since it is only named in passthru. This patch doesn't cache the builds, but they can be cached by adding them to release-cross. 
3. Make a generic build hook for installing wasm plugins. 
https://github.com/RossSmyth/nixpkgs/compare/nixos-navidrome-adapt-to-new-plugin-options/zkksrlwytmym...RossSmyth:nixpkgs:navidromeplugins.nd-lyrics-init-at-7.1.0/lrwnsmypyoyo

I think my strategy make more sense (though I wouldn't say all of it is ready to be merged right now), as making builders for each language when the only special part is the installPhase seems like duplicated effort.
