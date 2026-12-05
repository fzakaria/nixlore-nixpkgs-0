From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mercurial: fix passthru test (skip two sandbox-dependent tests)
Date: Sat, 05 Dec 2026 14:55:53 +0000
Message-ID: <597956.patch.007c52a5607b@nixpkgs.nixlore.dev>
In-Reply-To: <597956@nixpkgs.nixlore.dev>
References: <597956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597956/commits/007c52a5607b4793522261a8429098d80f2858d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c90100365642021eda93a04d8df53fa6b82bafb0)
---
 pkgs/by-name/me/mercurial/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 3305e2c18900..b9b9cc931f4e 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -272,6 +272,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
               test-profile.t
               test-simple-update.t
 
+              # inverted "suidbit" check runs a section setting the setgid bit,
+              # which the Nix sandbox denies, then crashes in the warning path
+              test-remotefilelog-permissions.t
+
+              # mmap is disabled on unknown filesystems such as ZFS before 7.3
+              # https://www.mercurial-scm.org/repo/hg/rev/475535523012
+              test-revlog-mmapindex.t
+
               EOF
 
               export HGTEST_REAL_HG="${mercurial}/bin/hg"
