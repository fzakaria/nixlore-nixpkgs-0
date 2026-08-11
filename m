From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave, brave-origin: build from source code
Date: Tue, 11 Aug 2026 15:04:24 +0000
Message-ID: <551523.patch.6ef1f9210d58@nixpkgs.nixlore.dev>
In-Reply-To: <551523@nixpkgs.nixlore.dev>
References: <551523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551523/commits/6ef1f9210d589994415fda6979d85556d43bd06e
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 2.0 Pro)
---
 .../networking/browsers/brave/browser.nix     |   842 +
 .../browsers/brave/chromium-info.json         |  1676 ++
 .../browsers/brave/darwin-devtools.nix        |    68 +
 .../networking/browsers/brave/default.nix     |    38 +-
 .../browsers/brave/gclient-deps.json          |   127 +
 .../networking/browsers/brave/make-brave.nix  |   348 -
 .../networking/browsers/brave/mk-chromium.nix |   105 +
 .../browsers/brave/packages/brave-origin.nix  |    21 -
 .../browsers/brave/packages/brave.nix         |    20 -
 .../networking/browsers/brave/redirect-cc.py  |    75 +
 .../browsers/brave/source-lock.json           |    24 +
 .../networking/browsers/brave/source.nix      |   175 +
 .../networking/browsers/brave/src-package.nix |    53 +
 .../networking/browsers/brave/update.mjs      |   278 +
 .../networking/browsers/brave/update.sh       |   269 +-
 .../web-discovery-project.package-lock.json   | 15755 ++++++++++++++++
 .../networking/browsers/brave/xcode-shims.nix |    96 +
 .../networking/browsers/chromium/common.nix   |   312 +-
 18 files changed, 19623 insertions(+), 659 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/brave/browser.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/chromium-info.json
 create mode 100644 pkgs/applications/networking/browsers/brave/darwin-devtools.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/gclient-deps.json
 delete mode 100644 pkgs/applications/networking/browsers/brave/make-brave.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/mk-chromium.nix
 delete mode 100644 pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
 delete mode 100644 pkgs/applications/networking/browsers/brave/packages/brave.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/redirect-cc.py
 create mode 100644 pkgs/applications/networking/browsers/brave/source-lock.json
 create mode 100644 pkgs/applications/networking/browsers/brave/source.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/src-package.nix
 create mode 100755 pkgs/applications/networking/browsers/brave/update.mjs
 create mode 100644 pkgs/applications/networking/browsers/brave/web-discovery-project.package-lock.json
 create mode 100644 pkgs/applications/networking/browsers/brave/xcode-shims.nix

[nixlore: this patch is 797466 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/browsers/brave/browser.nix b/pkgs/applications/networking/browsers/brave/browser.nix
diff --git a/pkgs/applications/networking/browsers/brave/chromium-info.json b/pkgs/applications/networking/browsers/brave/chromium-info.json
diff --git a/pkgs/applications/networking/browsers/brave/darwin-devtools.nix b/pkgs/applications/networking/browsers/brave/darwin-devtools.nix
diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
diff --git a/pkgs/applications/networking/browsers/brave/gclient-deps.json b/pkgs/applications/networking/browsers/brave/gclient-deps.json
diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
diff --git a/pkgs/applications/networking/browsers/brave/mk-chromium.nix b/pkgs/applications/networking/browsers/brave/mk-chromium.nix
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix b/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave.nix b/pkgs/applications/networking/browsers/brave/packages/brave.nix
diff --git a/pkgs/applications/networking/browsers/brave/redirect-cc.py b/pkgs/applications/networking/browsers/brave/redirect-cc.py
diff --git a/pkgs/applications/networking/browsers/brave/source-lock.json b/pkgs/applications/networking/browsers/brave/source-lock.json
diff --git a/pkgs/applications/networking/browsers/brave/source.nix b/pkgs/applications/networking/browsers/brave/source.nix
diff --git a/pkgs/applications/networking/browsers/brave/src-package.nix b/pkgs/applications/networking/browsers/brave/src-package.nix
diff --git a/pkgs/applications/networking/browsers/brave/update.mjs b/pkgs/applications/networking/browsers/brave/update.mjs
diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
diff --git a/pkgs/applications/networking/browsers/brave/web-discovery-project.package-lock.json b/pkgs/applications/networking/browsers/brave/web-discovery-project.package-lock.json
diff --git a/pkgs/applications/networking/browsers/brave/xcode-shims.nix b/pkgs/applications/networking/browsers/brave/xcode-shims.nix
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6ef1f9210d589994415fda6979d85556d43bd06e.patch
