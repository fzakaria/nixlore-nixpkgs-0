From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/lasuite-docs: introduce systemd slice
Date: Sat, 10 Oct 2026 22:07:20 +0000
Message-ID: <572618.patch.bf42ae066267@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618/commits/bf42ae0662677b04c6944ab74d90aa98bc77d032
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lasuite-docs-postgresql-setup.service` already referenced it although
it didn't exist so far. But given the application spans over multiple
systemd services, a slice makes sense to introduce.
---
 nixos/modules/services/web-apps/lasuite-docs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index 430490ebcd41..6dbfa9250f9e 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -39,6 +39,7 @@ let
 
   commonServiceConfig = {
     RuntimeDirectory = "lasuite-docs";
+    Slice = "system-lasuite-docs.slice";
     StateDirectory = "lasuite-docs";
     WorkingDirectory = "/var/lib/lasuite-docs";
 
@@ -362,6 +363,7 @@ in
   };
 
   config = mkIf cfg.enable {
+    systemd.slices.system-lasuite-docs = { };
     environment.systemPackages = [ manage ];
 
     # Some settings options in LaSuite has been renamed in 5.0.0
