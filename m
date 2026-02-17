From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 23:00:28 +0000
Message-ID: <491267.c3917514488@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3917514488
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So while we can't drop unfree entirely, the blast radius is much smaller.

Agreed, this is definitely an improvement. Unfortunately the user experience is still the same (they need to go out of their way to enable unfree etc.), but it is what it is.

> On waiting for an official release: B8293 is from December 2021 and targets .NET 6, which is EOL and marked insecure in nixpkgs. The current package is broken because dotnet-runtime points to .NET 8 (and soon .NET 10), but the app needs .NET 6. So the status quo doesn't actually work without NIXPKGS_ALLOW_INSECURE=1. That's what originally motivated this PR.

Ah, thanks for explaining the motivation for the PR. That makes total sense to me. I think we could also try contacting the dev to request a release compatible with .NET >6 be cut, but I'm fine with going ahead with this shim-based approach for now. Thanks again for the PR!
