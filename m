From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/85] ci: macos ci
Date: Sun, 24 May 2026 16:40:43 +0000
Message-ID: <523674.patch.caf8489104ac@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/caf8489104ac0d34b891e121ef57ed4c8b22c3ab
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitlab-ci.yml  | 12 ++++++++++++
 xzar-install.sh | 14 ++++++++------
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 2b60f687a2fc..a1919dea6f43 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -11,3 +11,15 @@ build:
     paths:
       - nixpkgs.tar.xz
 
+build_mac:
+  timeout: 10h
+  tags:
+  - nix
+  script:
+    - bash xzar-install.sh
+    - bash xzar.sh
+  stage: build
+  artifacts:
+    paths:
+      - nixpkgs.tar.xz
+
diff --git a/xzar-install.sh b/xzar-install.sh
index e9b32d41224e..0b80b97b6f17 100644
--- a/xzar-install.sh
+++ b/xzar-install.sh
@@ -6,11 +6,13 @@ nix-shell -p rustc cargo gcc pkg-config openssl --run "cargo install --git https
 nix profile install nixpkgs#pixz
 ~/.cargo/bin/xzar config add-server planai https://xzar.plan.ai "$XZAR_TOKEN"
 
-cp -L /etc/nix/nix.conf /etc/nix/nix.conf.
-rm /etc/nix/nix.conf
-mv /etc/nix/nix.conf. /etc/nix/nix.conf
+if [ "$(uname)" != "Darwin" ]; then
+  cp -L /etc/nix/nix.conf /etc/nix/nix.conf.
+  rm /etc/nix/nix.conf
+  mv /etc/nix/nix.conf. /etc/nix/nix.conf
 
-echo "substituters = https://cache.nixos.org/ https://xzar.plan.ai" | tee -a /etc/nix/nix.conf
-echo "trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= xzar.plan.ai:KUE66pjr6UX5HHCn9kedN1DJ2J5nSlBrKmE7tUjXewE=" | tee -a /etc/nix/nix.conf
+  echo "substituters = https://cache.nixos.org/ https://xzar.plan.ai" | tee -a /etc/nix/nix.conf
+  echo "trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= xzar.plan.ai:KUE66pjr6UX5HHCn9kedN1DJ2J5nSlBrKmE7tUjXewE=" | tee -a /etc/nix/nix.conf
 
-systemctl restart nix-daemon
+  systemctl restart nix-daemon
+fi
