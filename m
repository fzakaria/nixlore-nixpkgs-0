From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnupg25: handle missing UIDs in interactive imports
Date: Sat, 05 Dec 2026 14:04:12 +0000
Message-ID: <597940.patch.be3c324fd27c@nixpkgs.nixlore.dev>
In-Reply-To: <597940@nixpkgs.nixlore.dev>
References: <597940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597940/commits/be3c324fd27c66a3f60cce2a6e6eb095dffcc409
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep emitting IMPORT_CHECK before the confirmation prompt when a certificate has no user ID. Use an empty user ID in the status record to avoid dereferencing a missing UID node.
---
 ...-of-previously-known-keys-even-witho.patch | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch b/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch
index 3d4d801d1605..b68991072d81 100644
--- a/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch
+++ b/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch
@@ -14,13 +14,22 @@ This fixes two of the three broken tests in import-incomplete.scm.
 GnuPG-Bug-id: 4393
 Signed-off-by: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
 ---
- g10/import.c | 49 ++++++++++++-------------------------------------
- 1 file changed, 12 insertions(+), 37 deletions(-)
+ g10/import.c |   53 ++++++++++++++---------------------------------------
+ 1 file changed, 14 insertions(+), 39 deletions(-)
 
 diff --git a/g10/import.c b/g10/import.c
-index 63015e4..a1f7949 100644
+index 63015e4..3cc250e 100644
 --- a/g10/import.c
 +++ b/g10/import.c
+@@ -1315,7 +1315,7 @@ print_import_check (PKT_public_key * pk, PKT_user_id * id)
+   keyid_from_pk (pk, keyid);
+   hexfingerprint (pk, hexfpr, sizeof hexfpr);
+   write_status_printf (STATUS_IMPORT_CHECK, "%08X%08X %s %s",
+-                       keyid[0], keyid[1], hexfpr, id->name);
++                       keyid[0], keyid[1], hexfpr, id ? id->name : "");
+ 
+ }
+ 
 @@ -2009,7 +2009,6 @@ import_one_real (ctrl_t ctrl,
    int non_self_or_utk = 0;
    char pkstrbuf[PUBKEY_STRING_SIZE];
@@ -45,6 +54,15 @@ index 63015e4..a1f7949 100644
    if (screener && screener (keyblock, screener_arg))
      {
        log_error (_("key %s: %s\n"), keystr_from_pk (pk),
+@@ -2065,7 +2055,7 @@ import_one_real (ctrl_t ctrl,
+   if (opt.interactive && !silent)
+     {
+       if (is_status_enabled())
+-        print_import_check (pk, uidnode->pkt->pkt.user_id);
++        print_import_check (pk, uidnode ? uidnode->pkt->pkt.user_id : NULL);
+       merge_keys_and_selfsig (ctrl, keyblock);
+       tty_printf ("\n");
+       show_basic_key_info (ctrl, keyblock, from_sk);
 @@ -2148,19 +2138,10 @@ import_one_real (ctrl_t ctrl,
  	  }
      }
