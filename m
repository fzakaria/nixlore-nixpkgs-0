From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] percona-xtrabackup_{8_4,9_7}: enable strictDeps and structuredAttrs
Date: Wed, 25 Nov 2026 07:52:02 +0000
Message-ID: <592911.patch.ab2077e88aaf@nixpkgs.nixlore.dev>
In-Reply-To: <592911@nixpkgs.nixlore.dev>
References: <592911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592911/commits/ab2077e88aaffebe6334199e1aaac88be31174a5
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/percona-xtrabackup/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/backup/percona-xtrabackup/generic.nix b/pkgs/tools/backup/percona-xtrabackup/generic.nix
index 35c53045df17..d7e8b4d428ca 100644
--- a/pkgs/tools/backup/percona-xtrabackup/generic.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/generic.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash fetchSubmodules;
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     bison
     boost
