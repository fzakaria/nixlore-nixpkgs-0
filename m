From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] stdenv: pURL perl fix
Date: Fri, 03 Oct 2025 21:20:48 +0000
Message-ID: <448343.patch.a62b26b5f0d7@nixpkgs.nixlore.dev>
In-Reply-To: <448343@nixpkgs.nixlore.dev>
References: <448343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448343/commits/a62b26b5f0d752e82f8a5ed07bf1667726c29386
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl -0777 -i.original -pe 's|(fetchurl {\n      url = "mirror://cpan/authors/id/./.{2}/([^/]*)/(.*?))\n    };\n  };\n|\1\n      identifiers.purlParts = {\n        type = "cpan";\n        spec = "\2/\${pname}@\${version}";\n      };\n    };\n  };\n|igs' pkgs/top-level/perl-packages.nix
sed -i 's/buildPerlPackage {/buildPerlPackage rec {/g' pkgs/top-level/perl-packages.nix
---
 maintainers/scripts/nix-generate-from-cpan.pl |     6 +-
 pkgs/top-level/perl-packages.nix              | 11258 +++++++++++++---
 2 files changed, 9396 insertions(+), 1868 deletions(-)

[nixlore: this patch is 739392 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/scripts/nix-generate-from-cpan.pl b/maintainers/scripts/nix-generate-from-cpan.pl
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a62b26b5f0d752e82f8a5ed07bf1667726c29386.patch
