From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Wed, 12 Aug 2026 15:40:22 +0000
Message-ID: <551828.c5269027590@nixpkgs.nixlore.dev>
In-Reply-To: <551828@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828#issuecomment-5269027590
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an additional commit (\`openroad: fix build against 26Q3's updated dependencies\`) fixing three build breakages that only became visible once the pre-existing or-tools/Python 3.14 blocker was independently fixed (#551898) and the build could actually run to completion:

1. Two of the three carried OpenSTA/OpenROAD patches are now obsolete: the \`from_chars\` feature-test guard (OpenSTA commit \`a5921d1ca\`) is already present in 26Q3's vendored OpenSTA source, and \`error()\`'s raw \`sprintf\` buffer (OpenROAD PR #10127) was independently rewritten upstream to use \`fmt::format\`. Both now fail to apply (one as a no-op "already applied", one on changed context) and are dropped.
2. OpenROAD vendors its own slang copy (\`third-party/slang-elab\`), separate from nixpkgs' \`sv-lang_10\` (see #551902 for that one) — hits the identical fmt 12 \`fmt::format\`/\`fmt/core.h\` vs. \`fmt/format.h\` issue, same fix applied via \`postPatch\` since it's OpenROAD's own vendored copy.
3. New in 26Q3: \`src/web/CMakeLists.txt\` invokes several Python scripts directly as build steps (not just at runtime) to embed web/report assets; their shebangs needed patching too.

Verified: \`nix build .#openroad\` now succeeds — **100% tests passed, 0 failed out of 8101**, \`openroad -version\` reports \`26Q3\` as expected.
