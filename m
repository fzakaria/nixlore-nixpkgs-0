From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/61] darwin.file_cmds: update build for the 14.4 SDK
Date: Tue, 30 Sep 2025 01:45:04 +0000
Message-ID: <447364.patch.c8a5838007a9@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/c8a5838007a96c18ac113e7a98519c3fec1303ac
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/file_cmds/meson.build.in      | 3 +++
 .../darwin/apple-source-releases/file_cmds/package.nix         | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in
index 638742f978c2..9919a3d90b3a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/meson.build.in
@@ -4,7 +4,10 @@
 # Project settings
 project('file_cmds', 'c', version : '@version@')
 add_global_arguments(
+    # These are not defined automatically by Clang. Not having them defined causes compilation failures.
     '-DTARGET_OS_BRIDGE=0',
+    '-DTARGET_OS_EXCLAVECORE=0',
+    '-DTARGET_OS_EXCLAVEKIT=0',
     language : 'c',
 )
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix
index 584d2a312a60..7961a0125ae5 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/file_cmds/package.nix
@@ -53,6 +53,8 @@ let
         uint64_t xdi_xdtream_obj_id;
       };
       #define APFS_CLEAR_PURGEABLE 0
+      #define APFS_PURGEABLE_FLAGS_MASK 0xFFFF
+      #define APFSIOC_GET_PURGEABLE_FILE_FLAGS _IOR('J', 71, uint64_t)
       #define APFSIOC_MARK_PURGEABLE _IOWR('J', 68, uint64_t)
       #define APFSIOC_XDSTREAM_OBJ_ID _IOWR('J', 53, struct xdstream_obj_id)
       EOF
