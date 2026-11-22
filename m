From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: 1.15.18 -> 1.15.44
Date: Sun, 22 Nov 2026 18:25:21 +0000
Message-ID: <591782.c7083590249@nixpkgs.nixlore.dev>
In-Reply-To: <591782@nixpkgs.nixlore.dev>
References: <591782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591782#issuecomment-7083590249
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review on x86_64-linux: crewai as well as the packages for Python 3.13 and 3.14 build.

Regarding the disabled tests `test_http_transport_*` and `test_connect_cancelled_*`: they fail because `mcp.client.streamable_http.streamablehttp_client` was removed in mcp 2.x. crewai 1.15.44 still requires `mcp>=1.30.0,<2`. So the HTTP transport for MCP in crewai is probably broken at runtime as well, not only in the tests.

Suggestion: use `mcp_1` instead of `mcp`. However, `mcp_1` is 1.29.0, and crewai wants at least 1.30. So the dependency would either have to be relaxed or `mcp_1` would have to be updated.

`a2a-sdk` has the same problem: crewai requires `~=0.3.10`, nixpkgs has 1.3.0. However, a2a is optional in crewai.

---

This comment was written by me in German and machine-translated.
