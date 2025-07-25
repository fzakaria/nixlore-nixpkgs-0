From: "apoelstra" <apoelstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rawtherapee: fix version information
Date: Fri, 25 Jul 2025 00:34:40 +0000
Message-ID: <428189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428189
X-GitHub-Login: apoelstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing version logic dates to 68a38d6c0fac3 (PR 18368 on September 25, 2016). But rawtherapee switched from hg to git around 2015, so these cmake variables were wrong almost as soon as they were set.

Without this patch, running

    rawtherapee-cli --version

has the output

    RawTherapee, version , command line.

With this patch:

    RawTherapee, version 5.12, command line.

which is significantly better, although personally I'd prefer to also have a git commit ID.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428189
base-commit: 02109e62cb18ab407557376c24956ee7fa982aaa
