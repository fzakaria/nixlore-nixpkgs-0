From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Mon, 13 Jul 2026 19:41:41 +0000
Message-ID: <498806.c4961934482@nixpkgs.nixlore.dev>
In-Reply-To: <498806@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#issuecomment-4961934482
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it'd be better to target staging in case this breaks anything

This doesn't make any difference for this PR other than it taking more time to land. Master will go through the exact same checks before hitting channels.



> Regardless, I'll try to run a nixpkgs-review on this PR.

This will catch build errors (CI would have caught eval errors), but the danger with FHSEnv things is missing dependencies at runtime because linking will never explicitly fail in that case. Sadly it is not feasible to actually test all of these, so all we can do really is review carefully, merge, and hope for the best.
