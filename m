From: "chgardener" <chgardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: images above ~200k px are dropped in the nixpkgs build ("could not be decoded")
Date: Thu, 12 Nov 2026 14:50:01 +0000
Message-ID: <587126.c6826900832@nixpkgs.nixlore.dev>
In-Reply-To: <587126@nixpkgs.nixlore.dev>
References: <587126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587126#issuecomment-6826900832
X-GitHub-Login: chgardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — you're right, and I have to retract the root cause in the report.

**The `--single` / `1.14.48` code path was a bad inference.** I ran the same
nixpkgs 2.2.5 binary with a minimal config and it reads the exact file that
fails otherwise:

```
nixpkgs 2.2.5, minimal config   -> SEE
nixpkgs 2.2.5, my config        -> DECODE-FAILED
official 2.2.5, minimal config  -> SEE
official 2.2.5, my config       -> DECODE-FAILED
official 2.2.6, minimal config  -> SEE
official 2.2.6, my config       -> DECODE-FAILED
```

Same for the failing 480x500 PNG, and 2.2.6 behaves exactly as you predicted.
So the package build is fine, `Photon` does load, and this is not a Nixpkgs
bug — it is specific to my configuration. Sorry for the noise.

Artefacts you asked for, in a gist (GitHub gists refuse binary uploads, so the
PNGs are base64):

https://gist.github.com/chgardener/577ce57e5ee238a7776d503826997f9b

- `t500.png.b64` — the 480x500 PNG (17,799 bytes)
- `t400.png.b64` — the 480x400 crop of the same source (16,946 bytes), works
- `fail-run.json` — `opencode run --format json` transcript of the failure:
  the tool part's `output` is `"Image read successfully\n[1 image omitted:
  could not be decoded.]"`, `metadata.truncated` is `false`, and no image part
  reaches the provider
- versions: nixpkgs `opencode` 2.2.5, official v2.2.5 and v2.2.6, all
  x86_64-linux; a `--print-logs --log-level debug` run produced no
  photon/worker/resize lines, only the omission in the tool output

What my config has that a minimal one does not: two local plugins
([Rehydra](https://github.com/rehydra-dev/rehydra) 0.16.0 — a redaction plugin
that hooks `tool.execute.after` and rewrites every string in a tool result —
and Hindsight 0.2.8) and five MCP servers. That is presumably why a
mock-provider reproduction without them passes.

Working hypothesis, consistent with your `DecodeError` explanation: the
redaction hook mutates the image payload before normalisation, Photon then
rejects the bytes, and the omission lands in the tool output. I have not
isolated it yet — my attempt to run with only one plugin at a time was
inconclusive because plugins appear to load from the default config directory
regardless of `XDG_CONFIG_HOME`.

Unless you want to keep it open for that finding, please close this as not a
Nixpkgs bug. If I can produce a plugin-free reproduction I'll open a fresh
issue with it.
