From: "Connor Davis" <concurac@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam_mount: prepend security.wrapperDir to path (NixOS#201368)
Date: Sun, 19 Oct 2025 11:24:52 +0000
Message-ID: <453507.patch.79adad6d9548@nixpkgs.nixlore.dev>
In-Reply-To: <453507@nixpkgs.nixlore.dev>
References: <453507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453507/commits/79adad6d95480d75f59bde35b3b6eb7187761597
X-GitHub-Login: ConcurAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If security.enableWrappers is true, pam mount should use the wrapper
variants, namely fusermount, over the nix store variants.
---
 nixos/modules/security/pam_mount.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
index fbc5fe1ed2b3..1535ca9d430c 100644
--- a/nixos/modules/security/pam_mount.nix
+++ b/nixos/modules/security/pam_mount.nix
@@ -173,7 +173,9 @@ in
             if cfg.logoutTerm then "yes" else "no"
           }" kill="${if cfg.logoutKill then "yes" else "no"}" />
           <!-- set PATH variable for pam_mount module -->
-          <path>${lib.makeBinPath ([ pkgs.util-linux ] ++ cfg.additionalSearchPaths)}</path>
+          <path>${lib.optionalString config.security.enableWrappers (config.security.wrapperDir + ":")}${
+            lib.makeBinPath ([ pkgs.util-linux ] ++ cfg.additionalSearchPaths)
+          }</path>
           <!-- create mount point if not present -->
           <mkmountpoint enable="${if cfg.createMountPoints then "1" else "0"}" remove="${
             if cfg.removeCreatedMountPoints then "true" else "false"
