From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] docker-sbx: fix the update script, 0.34.0 -> 0.37.0
Date: Tue, 28 Jul 2026 15:59:14 +0000
Message-ID: <546714.c5106533356@nixpkgs.nixlore.dev>
In-Reply-To: <546714@nixpkgs.nixlore.dev>
References: <546714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546714#issuecomment-5106533356
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there is a breaking change in 0.35.0:

> Host environment variables are no longer used for authentication. Previous versions automatically detected API keys in predefined environment variables (such as ANTHROPIC_API_KEY) and injected them into model provider requests. Starting with this release, sandboxes only authenticate using credentials you've explicitly stored, or OAuth for agents that support it. If you relied on environment variables, run the new sbx secret import command once to move your keys into the keychain. See the [credentials documentation](https://docs.docker.com/ai/sandboxes/security/credentials/) for details.

Therefore this update is not acceptable for backport
