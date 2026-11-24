From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: disallow references to check inputs
Date: Tue, 24 Nov 2026 10:41:28 +0000
Message-ID: <588399.c7129115644@nixpkgs.nixlore.dev>
In-Reply-To: <588399@nixpkgs.nixlore.dev>
References: <588399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588399#issuecomment-7129115644
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I don't think we need to check `depsBuildBuildPropagated` or such at all, because those don't have an equivalent in `checkInputs`
- true
- not checking propagation will explode in stuff like python, where propagation is a LOT of implicit dependencies you *do not* want to individually list. E.g. because listing all the deps in the tree individually also means removing deps of something in the tree you'd be left with unused dependencies on consumers that listed these
