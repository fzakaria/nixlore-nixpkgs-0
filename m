From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Mon, 31 Aug 2026 18:01:47 +0000
Message-ID: <551898.c5482387993@nixpkgs.nixlore.dev>
In-Reply-To: <551898@nixpkgs.nixlore.dev>
References: <551898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898#issuecomment-5482387993
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last \`nixpkgs-review\` failures on this PR (\`or-tools\`, \`openroad\`,
\`librelane\` and their sub-outputs) aren't caused by anything in this diff --
they trace to an unrelated, pre-existing bug in \`gtest\`'s own packaging:
\`withAbseil = true\` (which this PR's \`checkInputs\` uses via \`gtest' =
gtest.override { withAbseil = true; }\`) puts \`abseil-cpp\`/\`re2\` under
\`nativeBuildInputs\` instead of \`buildInputs\`, so CMake's
\`find_package(absl)\` can't find Abseil's package config and \`gtest\` itself
fails to configure. \`or-tools\` is the only caller in nixpkgs that ever sets
\`withAbseil = true\`, so this was a latent bug nobody had hit before.

Fix filed separately: #558488. I'll rebase this branch on top of it and
re-run \`nixpkgs-review\` once that's in, so the review here reflects this
PR's actual changes rather than the unrelated \`gtest\` failure.
