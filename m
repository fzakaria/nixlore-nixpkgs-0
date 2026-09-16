From: "zacharygoulet" <zacharygoulet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Wed, 16 Sep 2026 03:48:36 +0000
Message-ID: <553112.c5691743396@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5691743396
X-GitHub-Login: zacharygoulet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I skipped what actually broke, my bad. It didn't break a build directly, but it broke a check phase i have in which i run clang-tidy.

In the sandbox, clang-tidy's wrapper can't find #!/bin/sh, now that its not a full nix store path anymore which is the alleged regression of switching from substituteAll to substitute. (That part fails silently, but after that, I get plenty of clang-tidy errors, because it fails to find files, if I understand correctly).
