From: "dmezhnov" <dmezhnov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knitcalc: init at 1.8.79+102
Date: Tue, 18 Aug 2026 03:46:46 +0000
Message-ID: <530513.c5323341671@nixpkgs.nixlore.dev>
In-Reply-To: <530513@nixpkgs.nixlore.dev>
References: <530513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530513#issuecomment-5323341671
X-GitHub-Login: dmezhnov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update, plus a note on the comment above.

The `pubspecLockFilePath` workaround now goes through `env`, as @Prince213 pointed out in #553331: `env.pubspecLockFilePath` is what survives `__structuredAttrs`, and the line disappears once that PR lands. My own builder fix (#553638) turned out to be the later duplicate of it and is closed in its favour.

Where this PR stands:

* CI is green across the board, `Lint / nixpkgs-vet` included. As far as I can tell this is the first package to combine `buildFlutterApplication` with the `__structuredAttrs = true` that nixpkgs-vet requires of new packages, which is what the four-line comment in `package.nix` is about.
* Built on x86_64-linux from this revision: `result/bin/knitcalc --version` prints `knitcalc 1.8.79+102` and exits 0 with no display, and `postInstall`'s `.desktop`, `.metainfo.xml` and 256×256 icon are all in place. The UI starts and works.
* 1 rebuild on Linux, 0 on darwin.

@qzylinra I would rather not close this one: it is one new leaf package by the upstream developer, one rebuild on Linux, and the run is green — but if you see a concrete problem in the expression, tell me and I will fix it.

@ericdallo, @NixOS/flutter — would one of you have time for a look? It is a first-time contribution, so I have very likely missed conventions somewhere; I am happy to rework anything, and the package is my own software, so upstream changes are not a problem either.

Disclosure: this comment and the changes in this PR were written with Claude Code (claude-opus-5); the commits carry the corresponding `Assisted-by:` trailers.
