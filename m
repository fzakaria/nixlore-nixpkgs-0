From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_mptcp: remove cruft
Date: Sun, 05 Apr 2026 06:12:45 +0000
Message-ID: <506876.patch.a8236f15f62f@nixpkgs.nixlore.dev>
In-Reply-To: <506876@nixpkgs.nixlore.dev>
References: <506876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506876/commits/a8236f15f62fbd620a5080990843237fa4813627
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from https://github.com/NixOS/nixpkgs/commit/a3f854aef368fb5c13fdf1477a546f93c20b683c
---
 .../os-specific/linux/kernel/mptcp-config.nix | 28 -------------------
 1 file changed, 28 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/mptcp-config.nix

diff --git a/pkgs/os-specific/linux/kernel/mptcp-config.nix b/pkgs/os-specific/linux/kernel/mptcp-config.nix
deleted file mode 100644
index 1fb5c3fe0c4d..000000000000
--- a/pkgs/os-specific/linux/kernel/mptcp-config.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib }:
-with lib.kernel;
-{
-  # DRM_AMDGPU = yes;
-
-  IPV6 = yes;
-  MPTCP = yes;
-  IP_MULTIPLE_TABLES = yes;
-
-  # Enable advanced path-managers...
-  MPTCP_PM_ADVANCED = yes;
-  MPTCP_FULLMESH = yes;
-  MPTCP_NDIFFPORTS = yes;
-  # ... but use none by default.
-  # The default is safer if source policy routing is not setup.
-  DEFAULT_DUMMY = yes;
-  DEFAULT_MPTCP_PM.freeform = "default";
-
-  # MPTCP scheduler selection.
-  MPTCP_SCHED_ADVANCED = yes;
-  DEFAULT_MPTCP_SCHED.freeform = "default";
-
-  # Smarter TCP congestion controllers
-  TCP_CONG_LIA = module;
-  TCP_CONG_OLIA = module;
-  TCP_CONG_WVEGAS = module;
-  TCP_CONG_BALIA = module;
-}
