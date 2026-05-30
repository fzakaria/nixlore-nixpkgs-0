From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icesl: 2.4.1 -> 20261109
Date: Sat, 30 May 2026 10:08:10 +0000
Message-ID: <522309.c4582497954@nixpkgs.nixlore.dev>
In-Reply-To: <522309@nixpkgs.nixlore.dev>
References: <522309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522309#issuecomment-4582497954
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified by re-fetching each source on `x86_64-linux`. **4 of the 6 resolve correctly** with the updated hashes:

- ✅ `icesl`
- ✅ `labelife-label-printer`
- ✅ `mblock-mlink`
- ✅ `ndi-6`

But **`ocenaudio` and `sundtek` still mismatch** as of today, even with this PR's new hashes:

    ocenaudio  specified: sha256-oDOAPusm5Siiokcl8UkOy5FhhT1y5nd4qcFfmF9yTF4=
               got:       sha256-OFQsm+YWDKTffVQ/gQ5j1JhZ7SzN2tmWURAcqg4K4vs=
    sundtek    specified: sha256-EorCPpvOjSvZPlChESy9AG5j2RRujcLIZuA4BydJym0=
               got:       sha256-BrAYfxjnUJhw59xSSGw9R7DDOEicDBqBnC7LNf1pvvM=

This looks like more than a stale hash for those two — both fetch from non-reproducible upstreams:

- **`sundtek`** uses a rolling URL with no version (`.../netinst/${platform}/installer.tar.gz`); the `version` attr is only a label, so the hash will drift whenever upstream re-rolls the installer.
- **`ocenaudio`** is version-pinned but served via a PHP endpoint (`index.php/...?version=v3.15.3`) that appears to repackage the `.deb` non-deterministically.

So re-bumping those two will work only until the next upstream re-roll. The other four are good to go.

Disclosure: build/fetch verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-linux; results reviewed by me.
