From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 02 Feb 2026 14:54:33 +0000
Message-ID: <466611.c3835614394@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#issuecomment-3835614394
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make sense to upstream any of the patches @neobrain?

* It would be nice if we found a way to make the skip-distributable.patch unnecessary (see my other comment)
* Processing's gradle build pulls the "latest main" from processing-website and processing-examples, which is not compatible with nix's reproducibility requirements. But we need to maintain pins in deps.json anyway, and the substituteInPlace line added in 5af181bfbeb4adcd78cebdb1e98acc23641cbbf3 isn't the worst thing to have. No action needed from upstream.
* `fix-permissions.patch` could be merged upstream, at least I don't see any downside in doing so

(btw, quick reminder that the nixpkgs review queue is prioritized by number of upvotes on the PR description :innocent: )
