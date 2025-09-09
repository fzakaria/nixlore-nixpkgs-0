From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/opensnitch: add audit socket path option
Date: Tue, 09 Sep 2025 16:45:37 +0000
Message-ID: <441506.patch.d4ebfe389fb2@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506/commits/d4ebfe389fb23492887e76ae05bdeafb0bc937e0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/opensnitch.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
index 26c015a8107e..d6248bd15fe2 100644
--- a/nixos/modules/services/security/opensnitch.nix
+++ b/nixos/modules/services/security/opensnitch.nix
@@ -167,6 +167,15 @@ in
               '';
             };
 
+            Audit.AudispSocketPath = lib.mkOption {
+              type = lib.types.path;
+              default = "/run/audit/audispd_events";
+              description = ''
+                Configure audit socket path. Used when
+                `settings.ProcMonitorMethod` is set to `audit`.
+              '';
+            };
+
             Rules.Path = lib.mkOption {
               type = lib.types.path;
               default = "/var/lib/opensnitch/rules";
