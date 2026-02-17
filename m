From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Tue, 17 Feb 2026 13:36:41 +0000
Message-ID: <491217.c3914748536@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3914748536
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I presume that the intent here is to allow Darwin builds with `sandbox=strict`?

When I do dotnet updates, I usually do a nixpkgs-review on the nix community builder, which uses `sandbox=relaxed` by default.  So the process has generally been:

1. run nixpkgs-review
2. make sure only the things I expect to fail in the sandbox fail (these packages, marksman, etc)
3. run nixpkgs-review again with --no-sandbox

So I was hoping to make everything buildable in the sandbox just to simplify that process.

> We have already disabled a number of Sonarr tests that required network access, rather than open up the sandbox. Wouldn't we want to do the same here, or is this a better approach somehow?

It's not actually the sonarr tests failing in the sandbox.  vstest itself can't even start:  `vstest.console process failed to connect to testhost process after 90 seconds`.

I would like to track down what's actually going on here, because it shouldn't need network access.  If I had admin on a darwin machine I'd just run checkPhase in a dev shell with `sandbox-exec` and logging turned on.
