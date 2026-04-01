From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 01 Apr 2026 19:56:05 +0000
Message-ID: <505221.c4172617604@nixpkgs.nixlore.dev>
In-Reply-To: <505221@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#issuecomment-4172617604
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann thanks again for the earlier review!

> Initial question: Why not follow Stackage? We can just pin IHP to match for now. Updating to Stackage Nightly is planned.

I've now changed the PR to only override the deps specifically for the IHP packages (structured similiar to the amazonka changes I did a while ago). It works, but it adds many overrides.

I've checked how a switch to stackage nightly will impact this and it looks like it will only drop the `text-builder` override, the rest remains until the default hasql version is upgraded.

Btw `postgresqlTestHook` didn't help because the tests use postgres via docker
