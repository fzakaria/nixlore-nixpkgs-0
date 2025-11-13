From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove exec bit from files that don't need it
Date: Thu, 13 Nov 2025 17:42:43 +0000
Message-ID: <461314.patch.3126d71478b6@nixpkgs.nixlore.dev>
In-Reply-To: <461314@nixpkgs.nixlore.dev>
References: <461314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461314/commits/3126d71478b613c8ef68ef67121e44b66868eb38
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

find . -type f -executable ! -name '*.sh' -exec grep -L '^#!' {} \; | xargs chmod a-x
---
 nixos/lib/test-driver/src/test_driver/__init__.py          | 0
 nixos/modules/services/networking/speedify.nix             | 0
 pkgs/build-support/buildenv/builder.pl                     | 0
 pkgs/build-support/rust/fetchcargo-default-config.toml     | 0
 pkgs/by-name/de/dell-command-configure/wrapper-lib.c       | 0
 pkgs/by-name/go/google-cloud-sdk/alpha__init__.py          | 0
 pkgs/by-name/go/google-cloud-sdk/beta__init__.py           | 0
 pkgs/by-name/pa/papertrail/Gemfile                         | 0
 pkgs/by-name/ro/roc/package.nix                            | 0
 pkgs/by-name/sp/speedify/package.nix                       | 0
 pkgs/development/compilers/chicken/5/read-egg.scm          | 0
 pkgs/development/julia-modules/extract_artifacts.jl        | 0
 pkgs/development/julia-modules/extract_artifacts_16.jl     | 0
 pkgs/development/julia-modules/python/dedup_overrides.py   | 0
 pkgs/development/julia-modules/python/extract_artifacts.py | 0
 pkgs/development/julia-modules/python/minimal_registry.py  | 0
 pkgs/development/julia-modules/python/project.py           | 0
 pkgs/development/julia-modules/python/sources_nix.py       | 0
 pkgs/development/tools/electron/update_util.py             | 0
 19 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 nixos/lib/test-driver/src/test_driver/__init__.py
 mode change 100755 => 100644 nixos/modules/services/networking/speedify.nix
 mode change 100755 => 100644 pkgs/build-support/buildenv/builder.pl
 mode change 100755 => 100644 pkgs/build-support/rust/fetchcargo-default-config.toml
 mode change 100755 => 100644 pkgs/by-name/de/dell-command-configure/wrapper-lib.c
 mode change 100755 => 100644 pkgs/by-name/go/google-cloud-sdk/alpha__init__.py
 mode change 100755 => 100644 pkgs/by-name/go/google-cloud-sdk/beta__init__.py
 mode change 100755 => 100644 pkgs/by-name/pa/papertrail/Gemfile
 mode change 100755 => 100644 pkgs/by-name/ro/roc/package.nix
 mode change 100755 => 100644 pkgs/by-name/sp/speedify/package.nix
 mode change 100755 => 100644 pkgs/development/compilers/chicken/5/read-egg.scm
 mode change 100755 => 100644 pkgs/development/julia-modules/extract_artifacts.jl
 mode change 100755 => 100644 pkgs/development/julia-modules/extract_artifacts_16.jl
 mode change 100755 => 100644 pkgs/development/julia-modules/python/dedup_overrides.py
 mode change 100755 => 100644 pkgs/development/julia-modules/python/extract_artifacts.py
 mode change 100755 => 100644 pkgs/development/julia-modules/python/minimal_registry.py
 mode change 100755 => 100644 pkgs/development/julia-modules/python/project.py
 mode change 100755 => 100644 pkgs/development/julia-modules/python/sources_nix.py
 mode change 100755 => 100644 pkgs/development/tools/electron/update_util.py

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
old mode 100755
new mode 100644
diff --git a/nixos/modules/services/networking/speedify.nix b/nixos/modules/services/networking/speedify.nix
old mode 100755
new mode 100644
diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
old mode 100755
new mode 100644
diff --git a/pkgs/build-support/rust/fetchcargo-default-config.toml b/pkgs/build-support/rust/fetchcargo-default-config.toml
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/de/dell-command-configure/wrapper-lib.c b/pkgs/by-name/de/dell-command-configure/wrapper-lib.c
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/go/google-cloud-sdk/alpha__init__.py b/pkgs/by-name/go/google-cloud-sdk/alpha__init__.py
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/go/google-cloud-sdk/beta__init__.py b/pkgs/by-name/go/google-cloud-sdk/beta__init__.py
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/pa/papertrail/Gemfile b/pkgs/by-name/pa/papertrail/Gemfile
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/development/compilers/chicken/5/read-egg.scm b/pkgs/development/compilers/chicken/5/read-egg.scm
old mode 100755
new mode 100644
diff --git a/pkgs/development/julia-modules/extract_artifacts.jl b/pkgs/development/julia-modules/extract_artifacts.jl
old mode 100755
new mode 100644
diff --git a/pkgs/development/julia-modules/extract_artifacts_16.jl b/pkgs/development/julia-modules/extract_artifacts_16.jl
old mode 100755
new mode 100644
diff --git a/pkgs/development/julia-modules/python/dedup_overrides.py b/pkgs/development/julia-modules/python/dedup_overrides.py
old mode 100755
new mode 100644
diff --git a/pkgs/development/julia-modules/python/extract_artifacts.py b/pkgs/development/julia-modules/python/extract_artifacts.py
old mode 100755
new mode 100644
diff --git a/pkgs/development/julia-modules/python/minimal_registry.py b/pkgs/development/julia-modules/python/minimal_registry.py
old mode 100755
new mode 100644
diff --git a/pkgs/development/julia-modules/python/project.py b/pkgs/development/julia-modules/python/project.py
old mode 100755
new mode 100644
diff --git a/pkgs/development/julia-modules/python/sources_nix.py b/pkgs/development/julia-modules/python/sources_nix.py
old mode 100755
new mode 100644
diff --git a/pkgs/development/tools/electron/update_util.py b/pkgs/development/tools/electron/update_util.py
old mode 100755
new mode 100644
