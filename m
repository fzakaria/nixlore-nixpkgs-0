From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mercurial: fix passthru test (skip two sandbox-dependent tests)
Date: Fri, 04 Dec 2026 02:58:33 +0000
Message-ID: <597308.patch.106189527f7f@nixpkgs.nixlore.dev>
In-Reply-To: <597308@nixpkgs.nixlore.dev>
References: <597308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597308/commits/106189527f7fc32248e222a8c576b9eb605f7556
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
