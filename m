From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nixos/matomo: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:56 +0000
Message-ID: <450232.patch.cad96b434dcf@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/cad96b434dcfdbefaaa36aa339e0cef0a0dd7ab6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/matomo.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 29f73ab5458d..a4981a6ad6f8 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -169,6 +169,13 @@ in
         # TODO: might get renamed to MATOMO_USER_PATH in future versions
         # chown + chmod in preStart needs root
         PermissionsStartOnly = true;
+
+        StateDirectory = [
+          (baseNameOf dataDir)
+          "${baseNameOf dataDir}/misc"
+        ];
+        # Use User-Private Group scheme to protect Matomo data, but allow administration / backup via 'matomo' group
+        StateDirectoryMode = "2770";
       };
 
       # correct ownership and permissions in case they're not correct anymore,
@@ -197,11 +204,7 @@ in
         ln -sfT ${cfg.package} ${dataDir}/current-package
       '';
       script = ''
-        # Use User-Private Group scheme to protect Matomo data, but allow administration / backup via 'matomo' group
-        # Copy config folder
-        chmod g+s "${dataDir}"
         cp -r "${cfg.package}/share/config" "${dataDir}/"
-        mkdir -p "${dataDir}/misc"
         chmod -R u+rwX,g+rwX,o-rwx "${dataDir}"
 
         # check whether user setup has already been done
