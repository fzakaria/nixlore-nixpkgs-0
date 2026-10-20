From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: avoid copying up existing file bind mount targets
Date: Tue, 20 Oct 2026 09:52:08 +0000
Message-ID: <576316.patch.5d8ce5dced91@nixpkgs.nixlore.dev>
In-Reply-To: <576316@nixpkgs.nixlore.dev>
References: <576316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576316/commits/5d8ce5dced912f5f8e1fd85f99b6e15b8a7b4d40
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Activation touches file bind mount targets even when they already exist
in the new lower layer. This copies them into the persistent upperdir
with origin handles that refer to that generation's metadata image.

Only create missing targets. Extend the mutable overlay VM test to check
that a bind mount over a declared regular file survives two generation
switches without copying its target into the upperdir.

Assisted-by: Codex (OpenAI GPT-6.1-Sol)
---
 nixos/modules/system/etc/etc.nix               |  4 +++-
 nixos/tests/activation/etc-overlay-mutable.nix | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index cfed543714ea..4482c1ec9c50 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -333,7 +333,9 @@ in
                   ${
                     if config.system.etc.overlay.mutable then
                       ''
-                        if [[ -f "$mountPoint" ]]; then
+                        # Avoid copying up an existing lower-layer placeholder
+                        # and retaining its origin handle across generations.
+                        if [[ -f "$mountPoint" && ! -e "$tmpMountPoint" ]]; then
                           touch "$tmpMountPoint"
                         elif [[ -d "$mountPoint" ]]; then
                           mkdir -p "$tmpMountPoint"
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index 3bfe85db8fdd..38f564f7268b 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -12,6 +12,10 @@
       system.etc.overlay.mutable = true;
 
       environment.etc = {
+        declared-filemount = {
+          text = "";
+          mode = "0644";
+        };
         modetest = {
           text = "foo";
           mode = "300";
@@ -118,6 +122,8 @@
         # File
         machine.succeed("touch /etc/filemount")
         machine.succeed("mount --bind /dev/null /etc/filemount")
+        machine.succeed("echo preserved > /run/bind-source")
+        machine.succeed("mount --bind /run/bind-source /etc/declared-filemount")
 
         machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
 
@@ -136,9 +142,13 @@
         print(machine.succeed("findmnt /etc/mountpoint"))
         print(machine.succeed("stat /etc/mountpoint/extra-file"))
         print(machine.succeed("findmnt /etc/filemount"))
+        assert machine.succeed("cat /etc/declared-filemount").strip() == "preserved"
+        machine.succeed("test ! -e /.rw-etc/upper/declared-filemount")
 
         machine.succeed(f"{newergen} switch")
         assert machine.succeed("cat /etc/newergen") == "newergen"
+        assert machine.succeed("cat /etc/declared-filemount").strip() == "preserved"
+        machine.succeed("test ! -e /.rw-etc/upper/declared-filemount")
 
         tmpMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc\\..*'").rstrip()
         print(tmpMounts)
