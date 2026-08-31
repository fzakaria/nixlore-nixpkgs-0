From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agent-client-protocol: 0.12.0 -> 0.12.1
Date: Mon, 31 Aug 2026 16:15:33 +0000
Message-ID: <558455.c5481134812@nixpkgs.nixlore.dev>
In-Reply-To: <558455@nixpkgs.nixlore.dev>
References: <558455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558455#issuecomment-5481134812
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Mistralai recipe now supplies the workflow compression and telemetry test dependencies. Tests that pass with those dependencies are enabled, while four telemetry tests requiring local test servers remain disabled because local socket binding is unavailable in the Nix sandbox.

The Mistral Vibe recipe removes stale exclusions and documents the remaining sandbox, subprocess, snapshot dependency, and test lifecycle limitations.

Unexcluded test runs were used to classify failures:
- Mistralai: 619 passed, 46 skipped, 4 sandbox failures.
- Mistral Vibe: 9,956 passed, 100 skipped, 191 failures, including snapshot and environment-dependent tests.
