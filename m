From: "xscriptor" <xscriptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfetch: init at 1.0.1
Date: Mon, 12 Oct 2026 11:15:11 +0000
Message-ID: <566894.c6123151835@nixpkgs.nixlore.dev>
In-Reply-To: <566894@nixpkgs.nixlore.dev>
References: <566894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566894#issuecomment-6123151835
X-GitHub-Login: xscriptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Thanks for the review! I've pushed a fix-up commit:

- Switched to the `finalAttrs` pattern and used `tag = "v${finalAttrs.version}"` for `fetchFromGitHub` (the tag and the `rev` tarball are byte-identical, so the hash is unchanged).
- Dropped the leading "A" from the `description`.
- Computed the real `src` and `cargoHash` values — both previous hashes were wrong/stale, which is why every build failed.
- Removed `sourceRoot`: the crate moved to the repository root, so `"${src.name}/xfetch"` pointed to a directory that doesn't exist in the `v1.0.0` tarball and the build would `cd` into it and fail.
- Added a `passthru.tests.version` smoke test so the binary is exercised on all platforms.
- Filled in the PR template.

Built and smoke-tested on x86_64-linux (`xfetch --version`; full test suite: 218 unit + 6 e2e tests passed). Could you take another look?

> AI disclosure: this commit and comment were produced with the assistance of OpenCode v2.0.26 running DeepSeek V4.1 Flash, under my review.
