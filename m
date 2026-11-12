From: "chgardener" <chgardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: images above ~200k px are dropped in the nixpkgs build ("could not be decoded")
Date: Thu, 12 Nov 2026 18:24:22 +0000
Message-ID: <587126.c6832245171@nixpkgs.nixlore.dev>
In-Reply-To: <587126@nixpkgs.nixlore.dev>
References: <587126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587126#issuecomment-6832245171
X-GitHub-Login: chgardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix found, applied locally — closing this as not-a-nixpkgs-bug.

Cause was the Rehydra plugin in my OpenCode config, not the package. `read` hands the image to plugin hooks as `{type:"file", uri:"data:image/png;base64,…", mime:"image/png"}`; Rehydra's POSTAL_CODE recognizer matched digit runs inside the base64, substituted `<PII/>` tags and the payload stopped decoding. With `plugins = []` the same nixpkgs binary renders every one of the test PNGs.

Local fix (the plugin wrapper now treats V2 file parts as opaque bytes and restores them by marker): commit `1cc1d6c1` in my flake, docs in `docs/aspects/ops.md`. Upstream report with a secret-free repro: rehydra-ai/rehydra-sdk#137.

Thanks for the pushback that led to the retraction — the package was never at fault.
