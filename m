From: "Robert Cambridge" <robert@cambridge.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd/initrd: reject /dev/root in fileSystems by default
Date: Mon, 01 Jun 2026 18:31:34 +0000
Message-ID: <526820.patch.3223e2296190@nixpkgs.nixlore.dev>
In-Reply-To: <526820@nixpkgs.nixlore.dev>
References: <526820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526820/commits/3223e2296190f5d718aa237495bd5765ef09b5c6
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd stage 1 does not create the /dev/root compatibility symlink
that scripted stage 1 derives from the root= kernel command line.

Reject fileSystems.*.device = "/dev/root" when systemd stage 1 is
enabled, and add boot.initrd.systemd.allowFileSystemsDevRoot as an
escape hatch for configurations that intentionally rely on it.

Assisted-by: OpenAI gpt-5.5
---
 nixos/modules/system/boot/systemd/initrd.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index f242cb8c6a5b..fbf2a5447d42 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -309,6 +309,20 @@ in
       '';
     };
 
+    allowFileSystemsDevRoot = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to allow {option}`fileSystems.*.device` to be set to
+        `/dev/root` when systemd stage 1 is enabled.
+
+        The scripted stage 1 init script creates `/dev/root` from the `root=`
+        kernel command line, but systemd stage 1, which became the default from
+        26.05, does not provide that symlink. Set this to true if you know that
+        `/dev/root` is being configured elsewhere.
+      '';
+    };
+
     emergencyAccess = mkOption {
       type =
         with types;
@@ -478,6 +492,25 @@ in
             cfg.root == "fstab" -> any (fs: fs.mountPoint == "/") (builtins.attrValues config.fileSystems);
           message = "The ‘fileSystems’ option does not specify your root file system.";
         }
+        {
+          assertion =
+            cfg.allowFileSystemsDevRoot
+            || !any (fs: fs.device == "/dev/root") (builtins.attrValues config.fileSystems);
+          message =
+            let
+              devRootFileSystems = filter (fs: fs.device == "/dev/root") (builtins.attrValues config.fileSystems);
+            in
+            ''
+              systemd stage 1 does not provide the `/dev/root` compatibility symlink used by scripted stage 1.
+
+              The following fileSystems entries set device = "/dev/root":
+              ${concatStringsSep "\n" (map (fs: "- ${fs.mountPoint}") devRootFileSystems)}
+
+              Replace `/dev/root` with a stable device path such as `/dev/disk/by-label/...`, `/dev/disk/by-uuid/...`,
+              or the appropriate `/dev/mapper/...` path, or set `boot.initrd.systemd.allowFileSystemsDevRoot = true` if
+              you know that `/dev/root` is being configured elsewhere.
+            '';
+        }
       ]
       ++
         obsoleteOpt
