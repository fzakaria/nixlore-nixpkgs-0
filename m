From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intelli-shell:_0.2.7_=E2=86=92_3.1.0?=
Date: Tue, 23 Sep 2025 13:06:40 +0000
Message-ID: <445490.c3323941717@nixpkgs.nixlore.dev>
In-Reply-To: <445490@nixpkgs.nixlore.dev>
References: <445490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445490#issuecomment-3323941717
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the project expects the tests to be run in debug mode, since these derives are gated behind `debug_assertions`. Maybe it would be okay to just set `checkType = "debug"` with a small comment explaining why?

Also just a small heads up that overriding `patchPhase` removes the ability for downstream users to do `intelli-shell.overrideAttrs { patches = [ ./my-modifications.patch ]; }`, you'll see `postPatch` used a lot more for these kind of `sed`s in nixpkgs for this reason :)
