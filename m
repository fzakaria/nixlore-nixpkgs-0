From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/acl: fix tests failing on some machines
Date: Tue, 10 Nov 2026 21:11:28 +0000
Message-ID: <586406.patch.6e4384203809@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406/commits/6e4384203809b1239ceae288b57f16eee3063651
X-GitHub-Login: Deric-W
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
