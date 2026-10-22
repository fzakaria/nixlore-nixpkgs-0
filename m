From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use DT_RPATH for alsa-lib instead of LD_LIBRARY_PATH
Date: Thu, 22 Oct 2026 05:59:40 +0000
Message-ID: <569098.c6333905316@nixpkgs.nixlore.dev>
In-Reply-To: <569098@nixpkgs.nixlore.dev>
References: <569098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569098#issuecomment-6333905316
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing: this no longer works with current releases. Adding any DT_RPATH to the binary (this version, the earlier `--add-rpath` pass, with or without the patched patchelf) makes patchelf grow the first `LOAD` segment (`0x300` → `0x12260`) into the next one at offset `0x128c`, and `ld.so` segfaults in `dl_main` before `main` (x86_64, 2.1.304 rebased onto master). Patching just `audio-capture.node` isn't possible either: it's embedded in Bun's `$bunfs` with no slack in `.dynstr`/`.dynamic`. Thanks @mirkolenz for the review.
