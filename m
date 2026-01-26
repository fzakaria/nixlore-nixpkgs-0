From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: make reviews sticky; ci/github-script/check-target-branch: do not "Request changes", add exemptions
Date: Mon, 26 Jan 2026 20:10:51 +0000
Message-ID: <483828.c3801542975@nixpkgs.nixlore.dev>
In-Reply-To: <483828@nixpkgs.nixlore.dev>
References: <483828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483828#issuecomment-3801542975
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a big PR to review! I think I buy it.

1. We're using HTML/Markdown comments to smuggle information between the CI that writes comments and CI that resolves comments. This is direct (there's only one channel) but is pretty brittle, as evidenced by the regexes in the PR.
2. The core change is that GitHub will now only *comment* on the PR instead of requesting changes. When Wolfgang and I dreamed up this request review workflow, we actually started with having a box on the comment that, when checked by anybody, would then dismiss the PR programmatically.

As in, try clicking this:

 - [x] Check me, @mdaniels5757!

When you do, the comment is edited, and it seemed possible to react to that.
