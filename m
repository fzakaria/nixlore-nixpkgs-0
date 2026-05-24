From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/85] ci: xzar install, upload to xzar
Date: Sun, 24 May 2026 16:40:27 +0000
Message-ID: <523674.patch.873b65794e9c@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/873b65794e9ccd664b4d7eca8b13702c8d781b2b
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitlab-ci.yml  |  2 ++
 xzar-install.sh | 15 +++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 xzar-install.sh

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 6de5da596bbc..6b713a227045 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -3,6 +3,8 @@ build:
   - nix
   script:
     - bash build.sh
+    - bash xzar-install.sh
+    - bash xzar.sh
   stage: build
   artifacts:
     paths:
diff --git a/xzar-install.sh b/xzar-install.sh
new file mode 100644
index 000000000000..29f25d8dc526
--- /dev/null
+++ b/xzar-install.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env bash
+
+set -euo pipefail
+
+nix-shell -p rustc cargo gcc pkg-config openssl --run "cargo install --git https://github.com/mkg20001/xzar xzar-client --bin xzar"
+~/.cargo/bin/xzar config add-server planai https://xzar.plan.ai "$XZAR_TOKEN"
+
+cp -L /etc/nix/nix.conf /etc/nix/nix.conf.
+rm /etc/nix/nix.conf
+mv /etc/nix/nix.conf. /etc/nix/nix.conf
+
+echo "substituters = https://cache.nixos.org/ https://xzar.plan.ai" | tee -a /etc/nix/nix.conf
+echo "trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= xzar.plan.ai:KUE66pjr6UX5HHCn9kedN1DJ2J5nSlBrKmE7tUjXewE=" | tee -a /etc/nix/nix.conf
+
+systemctl restart nix-daemon
