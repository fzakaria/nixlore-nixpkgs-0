From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Tue, 18 Aug 2026 09:06:11 +0000
Message-ID: <551898.c5326026591@nixpkgs.nixlore.dev>
In-Reply-To: <551898@nixpkgs.nixlore.dev>
References: <551898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898#issuecomment-5326026591
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage,

Next try:

> Addressed:
> - Moved the check_dependencies.py comment out of the postPatch string, shortened.
> - Confirmed pybind/pybind11#5305 (the original pybind11.patch) is merged upstream; added a TODO to drop it on the next pybind11 version bump.
> - Replaced the static python-3.14.patch with two fetchpatch entries pointing directly at the two upstream pybind11 commits (3bd75bd for eval.h, 236b32f for the test), using includes to drop the unrelated pyproject.toml hunk from the first one.
> - Shortened the surrounding comments.
> 
> Verified: pybind11's own suite passes (1559 assertions/17 cases, 885 passed/15 skipped), or-tools' ctest passes 611/611, `nix build .#or-tools` succeeds with no override.
