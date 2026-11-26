From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Thu, 26 Nov 2026 11:22:45 +0000
Message-ID: <538524.c7190649281@nixpkgs.nixlore.dev>
In-Reply-To: <538524@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#issuecomment-7190649281
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to v0.4.2 (released 2026-11-21): new core dependencies from upstream's reworked pyproject.toml, `pythonRelaxDeps` adjusted to the actual nixpkgs mismatches (sigstore pin, pillow/pypdf/rapidfuzz/ddgs floors, chardet/rich caps, boto3 bedrock floor), the emptied `api` extra kept as `api = []`, and the langfuse extra still omitted (nixpkgs 4.0.2 < upstream's >=4.7 floor). The updater now deletes upstream's stale lockfile before regenerating (npm preserves missing `resolved` URLs when merging). No NixOS module schema changes needed upstream — the module additionally sets `PYTHONNOUSERSITE=1` so upstream's runtime pip installs of chat-channel deps can't load from `~/.local`. Also added `socksio` since upstream's core `httpx[socks]` requirement isn't covered by plain `httpx`. `update.sh` edits and commit messages reworded accordingly (`nanobot serve` / the OpenAI-compatible API was retired upstream in 0.4.2; sessions are SQLite-backed now).
