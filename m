From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] binutils: fix CVE-2025-5245
Date: Tue, 07 Oct 2025 06:40:59 +0000
Message-ID: <449376.patch.c841c8e5981f@nixpkgs.nixlore.dev>
In-Reply-To: <449376@nixpkgs.nixlore.dev>
References: <449376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449376/commits/c841c8e5981fb5ec86acd00ea978626a6307920d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport derived from upstream commit; see:
https://nvd.nist.gov/vuln/detail/CVE-2025-5245

(cherry picked from commit 88ceb91bdfeab0552e6a57c578a4d286a7c49ecd)
---
 .../tools/misc/binutils/CVE-2025-5245.diff    | 26 +++++++++++++++++++
 .../tools/misc/binutils/default.nix           |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/misc/binutils/CVE-2025-5245.diff

diff --git a/pkgs/development/tools/misc/binutils/CVE-2025-5245.diff b/pkgs/development/tools/misc/binutils/CVE-2025-5245.diff
new file mode 100644
index 000000000000..27592a8d0e87
--- /dev/null
+++ b/pkgs/development/tools/misc/binutils/CVE-2025-5245.diff
@@ -0,0 +1,26 @@
+Backported patch originally targeted against 2.45.
+--- a/binutils/debug.c
++++ b/binutils/debug.c
+@@ -2554,9 +2554,6 @@ debug_write_type (struct debug_handle *info,
+     case DEBUG_KIND_UNION_CLASS:
+       return debug_write_class_type (info, fns, fhandle, type, tag);
+     case DEBUG_KIND_ENUM:
+-      if (type->u.kenum == NULL)
+-	return (*fns->enum_type) (fhandle, tag, (const char **) NULL,
+-				  (bfd_signed_vma *) NULL);
+       return (*fns->enum_type) (fhandle, tag, type->u.kenum->names,
+ 				type->u.kenum->values);
+     case DEBUG_KIND_POINTER:
+@@ -3097,9 +3094,9 @@ debug_type_samep (struct debug_handle *info, struct debug_type_s *t1,
+       break;
+
+     case DEBUG_KIND_ENUM:
+-      if (t1->u.kenum == NULL)
+-	ret = t2->u.kenum == NULL;
+-      else if (t2->u.kenum == NULL)
++      if (t1->u.kenum->names == NULL)
++	ret = t2->u.kenum->names == NULL;
++      else if (t2->u.kenum->names == NULL)
+ 	ret = false;
+       else
+ 	{
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 8f8a7a05ad22..e096631a1d34 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -87,6 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Backported against CVE patched in the 2.45 series. See:
     # https://nvd.nist.gov/vuln/detail/CVE-2025-5244
     ./CVE-2025-5244.diff
+
+    # Backported against CVE patched in the 2.45 series. See:
+    # https://nvd.nist.gov/vuln/detail/CVE-2025-5245
+    ./CVE-2025-5245.diff
   ];
 
   outputs = [
