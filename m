From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Thu, 07 May 2026 09:04:06 +0000
Message-ID: <477760.rc3200199031@nixpkgs.nixlore.dev>
In-Reply-To: <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3200199031
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix

Using `pkgs.path` as an input means we implicitly rebuild on _any_ change to the monorepo. The reason for this approach is to allow evaluating any part of the Nixpkgs revision being tested, from within the build sandbox.

That's not necessarily the end of the world, but it would show up as noise in eval and nixpkgs-review reports (for example). It'd become impossible to have a zero-rebuild PR.

I'd like to hear ideas for how we can avoid this, or how we can mitigate it on the CI/eval side (maybe the eval comparison can simply blacklist this test?)
