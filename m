From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: add updateScript
Date: Tue, 11 Aug 2026 14:03:28 +0000
Message-ID: <537416.r4907054552@nixpkgs.nixlore.dev>
In-Reply-To: <537416@nixpkgs.nixlore.dev>
References: <537416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537416#pullrequestreview-4907054552
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@zehuajun I looked into why the metadata hash changes between requests. The API response is semantically stable; only JSON object key order is non-deterministic. Across repeated requests, the raw SHA-256 changed, but after `jq -S .` the output was byte-for-byte identical (`sha256-SK0ovzE36GtyfMhg9DGtap0+YrFeZQrDIeBVjHDzvM8=`). This means we can avoid Save Page Now entirely: normalize the response in `fetchurl.postFetch`, and calculate the update hash with `curl -fsSL "$target_url" | jq -S . | nix hash file`.

I implemented that approach here:

- updater and normalized fetch: https://github.com/wrvsrx/nixpkgs/commit/0234566ead4f
- end-to-end version update: https://github.com/wrvsrx/nixpkgs/commit/ba941c7953fb

I tested the updater from a clean checkout of the first commit. It successfully updated `lark-cli` from 1.0.58 to 1.0.86; the generated `package.nix` matched the second commit byte-for-byte, and `nix-build -A lark-cli` plus `lark-cli --version` passed. This should be more reliable than depending on Web Archive snapshots while preserving fixed-output hash verification for real metadata changes.
