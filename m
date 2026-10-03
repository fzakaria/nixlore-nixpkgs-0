From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Sat, 03 Oct 2026 06:36:37 +0000
Message-ID: <491217.c5966415671@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-5966415671
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue myself on #565157. It looks like marksman already got a working fix in #554900. Reading that PR, the explanation of a dual mode socket connecting to `::ffff:127.0.0.1` and the sandbox considering it to be remote looks exactly right to me.

I [tested out the solution](https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/37100201858) in #554900 of setting `DOTNET_SYSTEM_NET_DISABLEIPV6=1` in `dotnetTestFlags` (on top of my #565157 PR) and everything came back green. So that seems to me like the right direction to take this PR until the sandbox can be fixed.
