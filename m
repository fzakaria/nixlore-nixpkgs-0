From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.18.0 -> 7.20.0
Date: Fri, 20 Mar 2026 02:15:28 +0000
Message-ID: <499949.c4094933729@nixpkgs.nixlore.dev>
In-Reply-To: <499949@nixpkgs.nixlore.dev>
References: <499949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499949#issuecomment-4094933729
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bug in this package (or maven integration) that results in hashes not being stable. For example, when I try to build it today, I get this mismatch:

```
error: build of '/nix/store/gvnfbn2ajy3jbp25chsh8ls1j91b4dxi-maven-deps-openapi-generator-cli-7.20.0.drv' on 'ssh://frame' failed: hash mismatch in fixed-output derivation '/nix/store/gvnfbn2ajy3jbp25chsh8ls1j91b4dxi-maven-deps-openapi-generator-cli-7.20.0.drv':
         specified: sha256-EXSqSBjBEQTerrSuFDdMOVZDAIWXRNZhtUMiI7pWUKQ=
            got:    sha256-Yr0C1vmIhbAA/wVEZKFwpRrKz1Ax7m/acIGwO/U/184=
error: Cannot build '/nix/store/gvnfbn2ajy3jbp25chsh8ls1j91b4dxi-maven-deps-openapi-generator-cli-7.20.0.drv'.
```

@B4dM4n did a nice job digging into why this happens [here](https://github.com/NixOS/nixpkgs/pull/483728#issuecomment-3932572541) but so far, to my knowledge, no one attempted to fix it once and for all. I was planning to continue where this comment left for a while but life happened.

All in all, I think we'll have to fix this hash problem before we are able to bump the version for the package.
