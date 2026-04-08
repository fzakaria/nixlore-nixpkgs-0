From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix aarch64-linux build failure
Date: Wed, 08 Apr 2026 15:54:30 +0000
Message-ID: <506893.c4207604477@nixpkgs.nixlore.dev>
In-Reply-To: <506893@nixpkgs.nixlore.dev>
References: <506893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506893#issuecomment-4207604477
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the patch is only relevant for a specific platform, then it must be conditionally included to avoid unnecessary rebuilds.

Generally in my experience we try to avoid unconditional patches, because it can be very easy to miss when they're no longer needed, or when patches with different conditionals conflict, and we end up with more broken packages.  The ideal thing to do in a situation like this, where we want to get a fix like this out quickly, but also ease maintenance going forward, is to apply the patch conditionally on master, and then submit a followup PR to staging (where we don't care about rebuilds) to make it unconditional.

I notice that this practice isn't documented where it should be in pkgs/README.md, though.  I'll see if I can do something about that.
