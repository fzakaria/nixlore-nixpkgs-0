From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: enable libudev support in userspace
Date: Sat, 24 Oct 2026 01:25:50 +0000
Message-ID: <578121.patch.fb689dccad95@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121/commits/fb689dccad95876f65c279c735168ce4f1e79a36
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add systemdLibs to userspace build inputs so configure can detect libudev.
Keep systemdMinimal for the vdev_id executable helper.

Validation: strict parse, nixfmt, actual ZFS userspace derivation evaluation,
and native libudev header, link and context smoke checks passed.

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: OpenAI Codex (GPT-6 Luna)
---
 pkgs/os-specific/linux/zfs/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index f5ac85472a36..e6a5735b40a5 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -25,6 +25,7 @@ let
       gnugrep,
       gnused,
       systemdMinimal,
+      systemdLibs,
       smartmontools,
       enableMail ? false,
       sysstat,
@@ -178,6 +179,7 @@ let
           zlib
           libuuid
           attr
+          systemdLibs
           libtirpc
           pam
         ]
