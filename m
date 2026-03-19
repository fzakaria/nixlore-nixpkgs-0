From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmtk: fix build with cmake 4
Date: Thu, 19 Mar 2026 03:12:09 +0000
Message-ID: <488619.c4087418890@nixpkgs.nixlore.dev>
In-Reply-To: <488619@nixpkgs.nixlore.dev>
References: <488619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488619#issuecomment-4087418890
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the wrapper issue reported in review.

Follow-up commit: `be21f1f1b3c1` (`cmtk: handle wrapper invocation without arguments`).

Verification:
- `nix build .#cmtk -L`
- `./result/bin/cmtk` now prints usage instead of trying to execute the private bin directory
- `./result/bin/cmtk describe --help` still works through the wrapper
