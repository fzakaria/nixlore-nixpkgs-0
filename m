From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] overlayfs: Add dependencies on upper dir mounts
Date: Sat, 18 Jul 2026 20:47:41 +0000
Message-ID: <543316.patch.45a1eccc0257@nixpkgs.nixlore.dev>
In-Reply-To: <543316@nixpkgs.nixlore.dev>
References: <543316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543316/commits/45a1eccc02571638b0f871603b17418bb48cb8b5
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/overlayfs.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
index 1ae8863faf18..0a979d20f1ac 100644
--- a/nixos/modules/tasks/filesystems/overlayfs.nix
+++ b/nixos/modules/tasks/filesystems/overlayfs.nix
@@ -129,7 +129,18 @@ let
             "upperdir=${upperdir}"
             "workdir=${workdir}"
           ]
-          ++ (map (s: "x-systemd.requires-mounts-for=${s}") lowerdir);
+          ++ (map (s: "x-systemd.requires-mounts-for=${s}") (
+            lowerdir
+            ++ lib.optionals (config.overlay.upperdir != null) [
+              # These aren't strictly required, because of the
+              # transitive dependencies through the
+              # preMountService. But it doesn't hurt to have them, and
+              # it would allow that service to be masked in some
+              # cases.
+              upperdir
+              workdir
+            ]
+          ));
       };
     };
 in
