From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt: fix for CVE-2026-107570
Date: Wed, 14 Oct 2026 05:40:03 +0000
Message-ID: <573899.patch.eeadd96e1341@nixpkgs.nixlore.dev>
In-Reply-To: <573899@nixpkgs.nixlore.dev>
References: <573899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573899/commits/eeadd96e1341be3deac273868d0ca740613029f1
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-becaus: master is on 2.4.3.
---
 pkgs/by-name/mu/mutt/CVE-2026-107570.patch | 28 ++++++++++++++++++++++
 pkgs/by-name/mu/mutt/package.nix           |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/mu/mutt/CVE-2026-107570.patch

diff --git a/pkgs/by-name/mu/mutt/CVE-2026-107570.patch b/pkgs/by-name/mu/mutt/CVE-2026-107570.patch
new file mode 100644
index 000000000000..cc3f8ce11cc7
--- /dev/null
+++ b/pkgs/by-name/mu/mutt/CVE-2026-107570.patch
@@ -0,0 +1,28 @@
+commit c66b3382b8a9e77fd918857410bd02dae6efc30a
+Author: rnhmjoj <rnhmjoj@eurofusion.eu>
+Date:   Wed Oct 14 07:19:04 2026 +0200
+
+    Fix OOB heap write in convert_file_from_to().
+    
+    Backported from 7752d93f to release 2.3.3.
+    See upstream issue https://gitlab.com/muttmua/mutt/-/work_items/533
+
+diff --git a/sendlib.c b/sendlib.c
+index ef0ca29f..1126b3fb 100644
+--- a/sendlib.c
++++ b/sendlib.c
+@@ -844,11 +844,11 @@ static size_t convert_file_from_to (FILE *file,
+ 
+   /* Copy them */
+   tcode = safe_malloc (ncodes * sizeof (char *));
+-  for (c = tocodes, i = 0; c; c = c1 ? c1 + 1 : 0, i++)
++  for (c = tocodes, i = 0; c; c = c1 ? c1 + 1 : 0)
+   {
+     if ((c1 = strchr (c, ':')) == c)
+       continue;
+-    tcode[i] = mutt_substrdup (c, c1);
++    tcode[i++] = mutt_substrdup (c, c1);
+   }
+ 
+   ret = (size_t)(-1);
+
diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index 861fb72d8c03..fe104f8d9317 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
   patches = [
     # Avoid build-only references embedding into 'mutt -v' output.
     ./no-build-only-refs.patch
+    # Fix for https://nvd.nist.gov/vuln/detail/cve-2026-107570
+    ./CVE-2026-107570.patch
   ]
   ++ lib.optional smimeSupport (fetchpatch {
     url = "https://salsa.debian.org/mutt-team/mutt/raw/debian/1.10.1-2/debian/patches/misc/smime.rc.patch";
