From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: fix permission in test workflow
Date: Sat, 01 Nov 2025 17:17:12 +0000
Message-ID: <457575.c3476570072@nixpkgs.nixlore.dev>
In-Reply-To: <457575@nixpkgs.nixlore.dev>
References: <457575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457575#issuecomment-3476570072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't actually work - the Test workflow fails to startup this way, because `members` is not a valid privilege in that context. I don't think the regular GHA token can access this data.

I'll need to skip running the these requests when in a pull_request context instead.
