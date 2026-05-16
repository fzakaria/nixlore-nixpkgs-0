From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 16 May 2026 10:10:09 +0000
Message-ID: <520522.c4466546601@nixpkgs.nixlore.dev>
In-Reply-To: <520522@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#issuecomment-4466546601
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed @MattSturgeon's security concern. This new guard uses authoritative GitHub API fetches on the privileged workflow and only uses the untrusted artifact as an identifier. This should no longer allow an attacker to minimize/add reactions on arbitrary reviews.

Edge case (IMO acceptable): an attacker could in theory forge the untrusted payload as an artifact to make the bot act on any PR's review comment. But this would only allow the attack to reach the same state that the workflow would achieve anyway (minimize if the condition passes, add-reaction if the condition passes). I have tried to find a way to gate this, but with the current model of separation and the limitation of GitHub's `context.payload.workflow_run.*`, I found that it's not feasible.

Next time I will be more careful when dealing with untrusted code/artifacts. Thanks for the review!
