From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/acl: fix tests failing on some machines
Date: Sun, 15 Nov 2026 18:51:28 +0000
Message-ID: <588700.patch.a6829b338e55@nixpkgs.nixlore.dev>
In-Reply-To: <588700@nixpkgs.nixlore.dev>
References: <588700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588700/commits/a6829b338e55fa2303368b2fab5af19e26bf4da1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be libtool generating `.lib/lt-setfacl`,
which fails when the test script is currently running as a user
different from `root`.

The reason for it succeeding on some machines is a race condition
between `setfacl` being executed as `root` and a different user,
depending which test runs it first (which varied depending on the
cores available to make).

Co-authored-by: Alexander Bantyev <balsoft@balsoft.eu>
(cherry picked from commit 6e4384203809b1239ceae288b57f16eee3063651)
---
 nixos/tests/acl.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/acl.nix b/nixos/tests/acl.nix
index 5f2b4e2b57fc..f9731daba19b 100644
--- a/nixos/tests/acl.nix
+++ b/nixos/tests/acl.nix
@@ -23,6 +23,9 @@ vmTools.runInLinuxVM (
     preCheck = ''
       cp test/test.passwd /etc/passwd
       cp test/test.group /etc/group
+      # Make sure all users we `su` to can modify the directory
+      # since libtool may generate a lt- prefixed binary
+      chmod -R 777 .libs
     '';
     doCheck = true;
     outputs = [ "out" ];
