From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Thu, 04 Jun 2026 20:00:40 +0000
Message-ID: <506184.c4625646348@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-4625646348
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The short answer is that it's about not bloating the resulting derivation with unnecessary runtime dependencies.

This is the more correct way of stating what I hinted at in my comment about extra artifacts. I can see this being a real problem. For example a mixRelease package generally bundles erts in the package itself. If its closure also pulled in erlang and its dependencies, that could be 300-1300MB+ of extra unnecessary dependencies.

As I've reflected on this more, we shouldn't change the default on deterministic builds, but we could improve the support for those who want to disable them. That means potentially a modification to a hook, or an extra hook, that will ensure that we get a proper output when they're disabled.
