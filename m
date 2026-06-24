From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat: correct esbuild symlink name on Darwin
Date: Wed, 24 Jun 2026 18:31:30 +0000
Message-ID: <534989.c4792456095@nixpkgs.nixlore.dev>
In-Reply-To: <534989@nixpkgs.nixlore.dev>
References: <534989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534989#issuecomment-4792456095
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to ignore the `x86_64-darwin` failure above, since it is unrelated to this PR and `x86_64-darwin` is being dropped after Nixpkgs 26.05.

It is a recent regression in `terminal-notifier`, a dependency of `pinchflat`: cb772b9e switched it to build from source, which fails on `x86_64-darwin` (`libarclite_macosx.a` was removed from recent Xcode; arm64 is unaffected) ([log](https://github.com/cohei/nixpkgs-review-gha/actions/runs/28112270781/job/83242552920#step:6:7762)).
