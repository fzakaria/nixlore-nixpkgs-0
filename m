From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Fri, 26 Sep 2025 14:40:32 +0000
Message-ID: <444821.c3339009718@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3339009718
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duckstation is one of its kind when it comes to licensing (putting it diplomatically), but I don't believe that it overall would prevent this PR from going through.

> ND (No Derivatives): prohibits distribution of modified versions. Packaging in nixpkgs usually involves patches, build system changes, or altered defaults, which could be considered derivative works. Even distributing compiled binaries might fall under this restriction.

I've tried to keep the build system as close to upstream as possible (I've had the update script check for the exact revision of vendored dependencies for example).

Patches may be an issue, but these patches don't change the functionality of the program nor is it enough of the original source code to count as a serious copyright violation in my opinion. I might see if dropping these patches could work (though cubeb/audio stops working if the unvendor patch is removed).

`lib.licenses.cc-by-nc-nd-40` also counts as an `unfree` license in nixpkgs, so no cached sources and compiled binaries will be distributed by nixpkgs CI.


> NC (NonCommercial): forbids use in commercial contexts, which is difficult to guarantee given that NixOS and nixpkgs are used in both personal and enterprise settings.

`unfree` covers this since commercial settings would want to avoid anything even tangentially related to a license violation. If one sells a copy of nixpkgs with this derivation on it, it wouldn't be a violation since it's only a build script to build duckstation.

> BY (Attribution): requires clear attribution, which we’d need to ensure is satisfied.

``` nix
''
      pushd ..
      install -Dm644 LICENSE -t $out/share/doc/duckstation
      install -Dm644 README.* -t $out/share/doc/duckstation
      install -Dm644 CONTRIBUTORS.md -t $out/share/doc/duckstation
      popd
''
```

I've copied the above files into the output. Nixpkgs currently doesn't have a treewide policy on license attribution outside of the `meta.licenses` attribute but gestures like this should satisfy BY.

What is being submitted to nixpkgs is not duckstation but a derivation builder (licensed under MIT) to build duckstation as NixOS isn't a source distribution.

Binary caches outside of nixpkgs distributing unfree software shouldn't be in our purview as the same argument can be had for other unfree software and the license violation would be on the admins of that particular cache.

I think the main blocker for duckstation would be if the source fetcher is blocked (Duckstation stops being published publicly on GitHub) or the release tarballs are also blocked (say it's a special link you need a password to use). Other than that, I don't see why we can't distribute a derivation like so.
