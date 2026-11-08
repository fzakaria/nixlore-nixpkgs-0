From: "Paolo Barbolini" <paolo.barbolini@m4ss.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-workspace: fix unsandboxed build on Ubuntu hosts
Date: Sun, 08 Nov 2026 12:30:41 +0000
Message-ID: <584932.patch.4d6e62bbe9f1@nixpkgs.nixlore.dev>
In-Reply-To: <584932@nixpkgs.nixlore.dev>
References: <584932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584932/commits/4d6e62bbe9f14c6da6e2273c8c7e4521bd63abed
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Region & Language KCM defaults UBUNTU_PACKAGEKIT to ON when the
build host's /etc/os-release has ID=ubuntu or ubuntu in ID_LIKE. With
packagekit-qt as a dependency, that conflicts with the
GLIBC_LOCALE_PREGENERATED=ON we already set and configure fails:

    CMake Error at CMakeLists.txt:309 (message):
      (UBUNTU_PACKAGEKIT || GLIBC_LOCALE_GEN) and
      GLIBC_LOCALE_PREGENERATED both enabled

The sandbox has no os-release, so sandboxed builds already get OFF.
Set it explicitly so configure no longer depends on the build host.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/kde/plasma/plasma-workspace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 782cc41d9c23..bc404b4e8200 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -54,6 +54,8 @@ mkKdeDerivation {
   '';
 
   extraCmakeFlags = [
+    # autodetected from the build host, conflicts with GLIBC_LOCALE_PREGENERATED
+    "-DUBUNTU_PACKAGEKIT=OFF"
     "-DGLIBC_LOCALE_GEN=OFF"
     "-DGLIBC_LOCALE_PREGENERATED=ON"
   ];
