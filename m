From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg25: honor debug-accept-no-uid on import
Date: Sat, 05 Dec 2026 14:04:13 +0000
Message-ID: <597940.patch.e4b4ee4bb184@nixpkgs.nixlore.dev>
In-Reply-To: <597940@nixpkgs.nixlore.dev>
References: <597940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597940/commits/e4b4ee4bb1846bd13c806d3ff7e23881aa7576aa
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the missing-UID skip only when debug-accept-no-uid is disabled. With the option enabled, let the existing insertion branch handle a new key.
---
 ...allow-import-of-previously-known-keys-even-witho.patch | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch b/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch
index b68991072d81..aecacdc2bacc 100644
--- a/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch
+++ b/pkgs/by-name/gn/gnupg25/0003-gpg-allow-import-of-previously-known-keys-even-witho.patch
@@ -18,7 +18,7 @@ Signed-off-by: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
  1 file changed, 14 insertions(+), 39 deletions(-)
 
 diff --git a/g10/import.c b/g10/import.c
-index 63015e4..3cc250e 100644
+index 63015e4..3b67221 100644
 --- a/g10/import.c
 +++ b/g10/import.c
 @@ -1315,7 +1315,7 @@ print_import_check (PKT_public_key * pk, PKT_user_id * id)
@@ -117,12 +117,12 @@ index 63015e4..3cc250e 100644
        err = 0;
        stats->skipped_new_keys++;
      }
-+  else if (err && !any_uid_left (keyblock))
++  else if (err && !(options & IMPORT_DEBUG_ACCEPT_NO_UID)
++           && !any_uid_left (keyblock))
 +    {
 +      if (!silent)
 +        log_info( _("key %s: new key but contains no user ID - skipped\n"), keystr(keyid));
-+      if (!(options & IMPORT_DEBUG_ACCEPT_NO_UID))
-+        err = 0;
++      err = 0;
 +      stats->no_user_id++;
 +    }
    else if (err)  /* Insert this key. */
