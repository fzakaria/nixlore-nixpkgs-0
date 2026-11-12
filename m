From: "chgardener" <chgardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: images above ~200k px are dropped in the nixpkgs build ("could not be decoded")
Date: Thu, 12 Nov 2026 18:00:39 +0000
Message-ID: <587126.c6831699758@nixpkgs.nixlore.dev>
In-Reply-To: <587126@nixpkgs.nixlore.dev>
References: <587126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587126#issuecomment-6831699758
X-GitHub-Login: chgardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing the loop: the local cause is isolated, and it is not nixpkgs. Retraction complete — please close this.

**What it is.** All plugin entries removed from my `opencode.json` (same nixpkgs 2.2.5 binary, same PNGs, only `plugins` changed, each run confirmed via the `msg="loading plugin"` log line):

| config | 480x400 PNG | 480x600 PNG |
|---|---|---|
| `plugins = []` | renders | renders |
| Hindsight only | renders | renders |
| **Rehydra 0.16.0 only** | **dropped** | **dropped** |
| both (real config) | dropped | dropped |

**Mechanism.** `read` returns the image as an OpenCode V2 file part, `{type:"file", uri:"data:image/png;base64,…", mime:"image/png"}`. Rehydra's plugin hooks (`tool.execute.after`, and the request scrub of a `tool-result` part) pass every string of a tool result through its anonymizer. Its POSTAL_CODE recognizer matches digit runs inside the base64 and substitutes `<PII type="POSTAL_CODE" id="…"/>`, changing the bytes. `Image.normalize` runs after `tool.execute.after`, so Photon then fails to decode — hence `[1 image omitted: could not be decoded.]`. It looks pixel/size-dependent only because a longer base64 contains more digit runs (480x600 → 2 tags, 480x400 → 1 tag, a 176-char image → 0 tags and it renders). No secret values are involved: the repro below runs with `envFiles: []`.

Minimal repro (no opencode needed), fixture PNGs as base64 plus the script:
https://gist.github.com/chgardener/e38b3b96c14859ce8193c64a123dd511
```
bun upstream-repro.mjs t600.png
{"uriRewritten":true,"tagsInserted":2,"bytesIdentical":false}
```
So the packaging theory was wrong on both counts: not the build (same binary passes with `plugins = []`) and not `--single`. The nixpkgs package is fine; I have reported the false-positive-in-base64 rewrite upstream.
