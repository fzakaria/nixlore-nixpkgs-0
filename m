From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc: document root requirement for direct container runs
Date: Sat, 17 Oct 2026 16:32:06 +0000
Message-ID: <575323.patch.7781ba462178@nixpkgs.nixlore.dev>
In-Reply-To: <575323@nixpkgs.nixlore.dev>
References: <575323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575323/commits/7781ba462178a6077def0b611b871fee4290042c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../running-nixos-tests-interactively.section.md      |  4 ++--
 .../manual/development/running-nixos-tests.section.md | 11 +++++++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 78df8d3d77c7..2e39f6f62c90 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -11,8 +11,8 @@ $ ./result/bin/nixos-test-driver
 ```
 
 ::: {.note}
-Tests using `systemd-nspawn` container machines require root privileges to run interactively,
-since the driver calls `systemd-nspawn` directly to start the containers:
+For tests using `systemd-nspawn` containers, run the driver as root
+(see [System Requirements](#sec-running-nixos-tests-requirements)):
 
 ```
 $ sudo ./result/bin/nixos-test-driver
diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index 3b1093f20a2a..d289d50a4bdf 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -51,6 +51,17 @@ See the documentation of the settings
 [`cgroups`](https://nix.dev/manual/nix/stable/development/experimental-features#xp-feature-cgroups)
 for more information.
 
+Tests using `systemd-nspawn` containers require the test driver to run as root.
+For sandboxed builds, Nix's `uid-range` feature runs the driver as UID 0 inside
+a user namespace, so invoking `nix-build` does not require root privileges.
+
+When running `nixos-test-driver` directly, use root privileges in both batch
+and [interactive mode](#sec-running-nixos-tests-interactively). For example:
+
+```ShellSession
+$ sudo ./result/bin/nixos-test-driver
+```
+
 If the test uses both `systemd-nspawn` [`containers`](#test-opt-containers) and QEMU virtual machine [`nodes`](#test-opt-nodes)
 and requires them share a common VLAN,
 `/dev/net` must be present in the sandbox.
