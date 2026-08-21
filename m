From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/jenkins: RootDirectory
Date: Fri, 21 Aug 2026 23:35:01 +0000
Message-ID: <555238.patch.ae7443b4f30d@nixpkgs.nixlore.dev>
In-Reply-To: <555238@nixpkgs.nixlore.dev>
References: <555238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555238/commits/ae7443b4f30de7984a2fa73c2de2645e9f9f0482
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../continuous-integration/jenkins/default.nix   | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 6201d1e5c535..fcb631f10e20 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -257,8 +257,22 @@ in
         StateDirectory = lib.mkIf (lib.hasPrefix "/var/lib/jenkins" cfg.home) "jenkins";
         StateDirectoryMode = "750";
         # For (possible) socket use
-        RuntimeDirectory = "jenkins";
+        RuntimeDirectory = [
+          "jenkins"
+          "jenkins/rootdir"
+          "jenkins/files"
+        ];
         RuntimeDirectoryMode = "700";
+        BindPaths = [
+          cfg.home
+          "/run/jenkins/files:/run/jenkins"
+        ];
+        BindReadOnlyPaths = [
+          builtins.storeDir
+          "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
+          "/etc/resolv.conf"
+        ];
+        RootDirectory = "/run/jenkins/rootdir";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
         LockPersonality = true;
