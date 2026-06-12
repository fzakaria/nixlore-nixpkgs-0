From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.1 -> 1.2.6
Date: Fri, 12 Jun 2026 17:59:18 +0000
Message-ID: <528874.c4693917768@nixpkgs.nixlore.dev>
In-Reply-To: <528874@nixpkgs.nixlore.dev>
References: <528874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528874#issuecomment-4693917768
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm. This time python3Packages.dulwich is failed to build and if I rebase your branch onto master and build with nixpkgs-review-gha's build job it still fails to build (for the same reason). Can you reproduce on you side? https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27418624259

Darwin builds require `sandbox==false` to match Hydra. While I do my best to make packages build in a relaxed sandbox, sometimes that's just not possible.

UPDATE: When I checked the dulwich test failures, they were all for external network access. That's a sandbox-related failure.

UPDATE 2: Let's focus on whether `dulwich` and its direct dependents build. All these new failing packages a week later are failing for their own causes.

UPDATE 3: A CVE notification came in yesterday, and this fixes it.
