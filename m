From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Sat, 28 Feb 2026 04:27:05 +0000
Message-ID: <494226.c3976338015@nixpkgs.nixlore.dev>
In-Reply-To: <494226@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#issuecomment-3976338015
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, @NickCao, I think the best way would be to allow each `buildOctavePackage` definition's `passthru` to allow packages to be given to the test script's derivation.

I don't want to figure out how to disable tests, since those are directly attached to the functions a program/script ships to Octave, and disabling those will not be easy. I would rather add dependencies to testing environments on a per-package basis, since so few of them (I think) need OpenGL support.
