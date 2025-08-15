From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.8 -> 4.22.3
Date: Fri, 15 Aug 2025 11:11:06 +0000
Message-ID: <433796.c3191271039@nixpkgs.nixlore.dev>
In-Reply-To: <433796@nixpkgs.nixlore.dev>
References: <433796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433796#issuecomment-3191271039
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started debugging this with the following patch:
```diff
diff --git a/buildtools/wafsamba/wafsamba.py b/buildtools/wafsamba/wafsamba.py
index 1a4943d6c5c..119574e5948 100644
--- a/buildtools/wafsamba/wafsamba.py
+++ b/buildtools/wafsamba/wafsamba.py
@@ -142,6 +142,8 @@ def SAMBA_LIBRARY(bld, libname, source,
                   enabled=True):
     '''define a Samba library'''
 
+    print(f"=========== Found library to install: {libname}, with pc_files {pc_files} ==============")
+
     # We support:
     # - LIBRARY: this can be used to link via -llibname
     # - MODULE:  this is module from SAMBA_MODULE()
@@ -410,6 +412,7 @@ def SAMBA_LIBRARY(bld, libname, source,
         t.link_name = link_name
 
     if pc_files is not None and not private_library:
+        print(f"=========== Attempting pc_file install: {pc_files} ==============")
         if pyembed:
             bld.PKG_CONFIG_FILES(pc_files, vnum=vnum, extra_name=bld.env['PYTHON_SO_ABI_FLAG'])
         else:
```
The first print triggers, the second does not. So while the libs are processed by waf, the pc is somehow skipped. Not sure yet why, need to debug this further.
