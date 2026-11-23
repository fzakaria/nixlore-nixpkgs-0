From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildDotnetModule: disable IPv6 for darwin tests with local networking
Date: Mon, 23 Nov 2026 19:40:56 +0000
Message-ID: <592026.c7111949338@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026#issuecomment-7111949338
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is opt-in via `__darwinAllowLocalNetworking`, not a blanket default. Beyond the packages already setting `DOTNET_SYSTEM_NET_DISABLEIPV6=1` by hand, this only adds the flag to `radarr`, `prowlarr`, and `github-runner`. Also, a similar fix in `fetch-nupkg/overrides.nix` would need to do the same introspection at build time instead of eval time.

Considering it a little more, I think the issue isn't specific to vstest either. That's just the case we're seeing the most loudly, because it fails before any tests run. Any .NET socket created without an explicit address family is dual mode, so any test that points `HttpClient` at `127.0.0.1` should hit the same error. If that framing makes more sense, I can reword the comment to describe the general reasoning instead of pointing at the vstest issue.
