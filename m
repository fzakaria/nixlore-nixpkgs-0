From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pull-request-target: increase retries for prepare step
Date: Sat, 01 Nov 2025 19:22:01 +0000
Message-ID: <457603.c3476701017@nixpkgs.nixlore.dev>
In-Reply-To: <457603@nixpkgs.nixlore.dev>
References: <457603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457603#issuecomment-3476701017
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the retry plugin has no upper bound for the interval: https://github.com/octokit/plugin-retry.js/blob/31bd239dd875860f4031b83d13b5a444cc3921c2/src/error-request.ts#L13C42-L13C49

So a value of 10 retries here, would end up waiting for up to 6-7 minutes or so. That's quite high, but not out of every reasonable range. Let's try and then look at the numbers we need in practice.
