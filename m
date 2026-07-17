From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4c: fix build
Date: Fri, 17 Jul 2026 11:08:41 +0000
Message-ID: <542616.c5002572136@nixpkgs.nixlore.dev>
In-Reply-To: <542616@nixpkgs.nixlore.dev>
References: <542616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542616#issuecomment-5002572136
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for spotting this. I reproduced the Fontconfig noise during Doxygen's DOT generation; it was non-fatal, but emitted 6,972 log lines.

I addressed it in `e40243fbd2f0` using `makeFontsConf` and `writableTmpDirAsHomeHook`, following existing nixpkgs patterns. This keeps the runtime wrapper for `python3` and `cc`, which is required for the installed `p4c` driver outside a development shell.

Verified on current master:

- full `p4c` build succeeds with 0 Fontconfig lines
- all installed binaries respond to `--version`
- `p4c` compiles upstream's `basic2-bmv2.p4` with an empty initial `PATH`
- `nixpkgs-review`: 1 package built

With this incorporated here, #542899 should no longer be needed.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
