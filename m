From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check/Owners workflow failed with "Error: Unhandled error: HttpError: Bad credentials"
Date: Thu, 04 Dec 2025 20:44:27 +0000
Message-ID: <467901.c3614254607@nixpkgs.nixlore.dev>
In-Reply-To: <467901@nixpkgs.nixlore.dev>
References: <467901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467901#issuecomment-3614254607
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear whether a 401 Bad Credentials error is actually retry-able in itself - it could also be that the token the job received was wrong or whatever.

The error appeared in the [checkout action](https://github.com/NixOS/nixpkgs/blob/master/.github/actions/checkout/action.yml). This action uses `actions/github-script`, which can take the `retries` option we use elsewhere. However, 401 errors are excluded by default.

I don't think we can fix all transient GitHub errors, unfortunately, so I'm tempted to close this was won't fix.
