From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: add updateScript
Date: Fri, 31 Jul 2026 15:54:43 +0000
Message-ID: <547378.r4830096205@nixpkgs.nixlore.dev>
In-Reply-To: <547378@nixpkgs.nixlore.dev>
References: <547378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547378#pullrequestreview-4830096205
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nix-update won't touch the second pinned fetch: testsuite mirrors binaryen's test/spec/testsuite submodule, and its correct value is the submodule pointer at the new tag, not the testsuite repo's HEAD. Fine for 131 (the pointer matches our pin at both version_130 and version_131), but upstream has moved it before, and a bot bump would keep the stale pin. Is there a reasonable way for the updateScript to also check the pin?
