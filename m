From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grist-core: run gVisor sandbox as container uid 0
Date: Wed, 30 Sep 2026 01:04:39 +0000
Message-ID: <568446.patch.42ba894416cf@nixpkgs.nixlore.dev>
In-Reply-To: <568446@nixpkgs.nixlore.dev>
References: <568446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568446/commits/42ba894416cf73552ab373883ed7f2a9ad4b4cbc
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module runs runsc with -rootless, where only container uid 0
is mapped to the service user. run.py used os.getuid(), an unmapped uid
inside the sandbox, so the sandboxed parser could not read uploaded
files (0600 in a 0700 tmp dir) and imports failed with
"PermissionError: [Errno 13]". Container uid 0 is the service user on
the host, so this grants nothing beyond what the service already has.

Part of #568407.
---
 pkgs/by-name/gr/grist-core/0001-nixos.patch | 22 +++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/0001-nixos.patch b/pkgs/by-name/gr/grist-core/0001-nixos.patch
index 4e75bbd44d80..0eb761399578 100644
--- a/pkgs/by-name/gr/grist-core/0001-nixos.patch
+++ b/pkgs/by-name/gr/grist-core/0001-nixos.patch
@@ -1,5 +1,5 @@
 diff --git a/sandbox/gvisor/run.py b/sandbox/gvisor/run.py
-index db074508..d94b3cc8 100755
+index db074508..8aa09637 100755
 --- a/sandbox/gvisor/run.py
 +++ b/sandbox/gvisor/run.py
 @@ -75,8 +75,8 @@ mounts = [             # These will be filled in more fully programmatically bel
@@ -13,7 +13,21 @@ index db074508..d94b3cc8 100755
  ] + (args.env or [])
  settings = {
    "ociVersion": "1.0.0",
-@@ -157,17 +157,13 @@ def preserve(*locations, short_failure=False):
+@@ -87,8 +87,12 @@ settings = {
+     # during imports, try commenting this section out. We could make imports work
+     # for any version of gvisor by setting mode when using tmp.dir to allow
+     # others to list directory contents.
++    # NixOS: runsc runs with -rootless, where only container uid 0 is mapped
++    # to the invoking (service) user. Any other uid is unmapped inside the
++    # sandbox and cannot read uploaded files (0600, owned by the service user),
++    # which breaks imports. Container uid 0 grants nothing beyond that user.
+     "user": {
+-      "uid": os.getuid(),
++      "uid": 0,
+       "gid": 0
+     },
+     "args": cmd_args,
+@@ -157,17 +161,13 @@ def preserve(*locations, short_failure=False):
      })
      preserved.add(location)
  
@@ -33,7 +47,7 @@ index db074508..d94b3cc8 100755
  
  # Support user-specific extra directories. This is handy if Python is
  # somewhere weird and there is a maze of soft links to get
-@@ -176,31 +172,7 @@ extra_dirs = os.environ.get('GVISOR_EXTRA_DIRS')
+@@ -176,31 +176,7 @@ extra_dirs = os.environ.get('GVISOR_EXTRA_DIRS')
  if extra_dirs:
    preserve(*extra_dirs.split(':'))
  
@@ -66,7 +80,7 @@ index db074508..d94b3cc8 100755
  
  # Set up any specific shares requested.
  if args.mount:
-@@ -227,18 +199,15 @@ settings['mounts'] = sorted(tmpfs_mounts, key=lambda mount: mount["destination"]
+@@ -227,18 +203,15 @@ settings['mounts'] = sorted(tmpfs_mounts, key=lambda mount: mount["destination"]
  # because gvisor is written in Go and doesn't use the standard library that faketime
  # tweaks.
  if args.faketime:
