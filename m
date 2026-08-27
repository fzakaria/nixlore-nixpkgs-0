From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/pgbackrest: optimize performance
Date: Thu, 27 Aug 2026 06:37:46 +0000
Message-ID: <556934.patch.c9a2e5258596@nixpkgs.nixlore.dev>
In-Reply-To: <556934@nixpkgs.nixlore.dev>
References: <556934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556934/commits/c9a2e5258596f91deff76acf16409f91cdecef45
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes in this commit cut the duration of the test in half.

Assisted-by: Claude Code (Claude Opus 5)
---
 nixos/tests/pgbackrest/sftp.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index efc2b2b7aa69..f9348aa3ff69 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -33,8 +33,13 @@ in
           sftp-host-key-hash-type = "sha256";
           sftp-host-user = "backup";
           sftp-private-key-file = "/var/lib/pgbackrest/sftp_key";
+          # speedup for transferring the 970 files in this test
+          bundle = true;
         };
 
+        # speedup for the test
+        settings.start-fast = true;
+
         stanzas.default.jobs.future = {
           schedule = "3000-01-01";
           type = "diff";
