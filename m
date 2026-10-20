From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: khal
Date: Tue, 20 Oct 2026 04:34:27 +0000
Message-ID: <576161.c6283460453@nixpkgs.nixlore.dev>
In-Reply-To: <576161@nixpkgs.nixlore.dev>
References: <576161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576161#issuecomment-6283460453
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failure for `python3Packages.reuse` on nixos-unstable (09063bd): `failed to produce output path for output 'man'`.

Cause as far as I can tell: the python builder now passes attributes as structured attrs, so `sphinxBuilders` arrives as a bash array and `sphinx-hook.sh`'s `eval "__sphinxBuilders=($sphinxBuilders)"` only sees its first element. Only the `html` builder runs (the kept build dir has `.sphinx/html` and nothing else), `installManPage` is never called, and the `man` output doesn't exist. #573479 replaces that line with `concatTo` and fixes it, but it went to staging on 2026-10-13 and isn't on master yet, so every sphinxHook package with a `man` output is affected until the next staging-next cycle.

Workaround I'm using meanwhile: `overrideAttrs (old: { outputs = lib.remove "man" old.outputs; sphinxBuilders = [ "html" ]; })`.

(Analysis done with Claude Code, claude-fable-5-1; I verified it with a kept failed build.)
