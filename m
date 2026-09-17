From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Thu, 17 Sep 2026 13:08:19 +0000
Message-ID: <562912.rc4037160632@nixpkgs.nixlore.dev>
In-Reply-To: <562912.rc4006671132@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev> <562912.rc4006671132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4037160632
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/docs-styleguide.js b/ci/github-script/docs-styleguide.js

Looked into the marketplace. Some options that i found:

- https://github.com/ethanis/nitpicker: Close to what we have, but unmaintained since years. Limited implementation.
- https://github.com/marketplace/actions/auto-comment: Triggers on actions, not on paths
- danger-js: Introduces the dangerfile-DSL and npm dependency tree; Seems the most mature and purpose fit.
- mergify: We don't use it.

We also key the review by topic and handle the Lifecycle. i.e. the review gets dismissed if the PR stops touching the path. None of the above tools does that.

This PR uses 0 external dependencies and is quite simple, only a ~150-lines script. If we further incorporate @MattSturgeon s suggestion about globbing we could possibly trim it further. 

If we choose to use danger.js it would come with ~80 dependencies/~35 MB that we need to install. (Not sure how that would be handled exactly)
