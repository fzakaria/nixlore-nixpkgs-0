From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/newt: add restartTrigger for env file
Date: Mon, 22 Jun 2026 17:28:41 +0000
Message-ID: <534319.patch.5158efb1e798@nixpkgs.nixlore.dev>
In-Reply-To: <534319@nixpkgs.nixlore.dev>
References: <534319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534319/commits/5158efb1e79884170ee05b4fd8c1647bcf1ed20b
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/newt.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
index 8b7a8bfa5f84..62cfdd45fd4d 100644
--- a/nixos/modules/services/networking/newt.nix
+++ b/nixos/modules/services/networking/newt.nix
@@ -105,6 +105,9 @@ in
       environment = {
         HOME = "/var/lib/private/newt";
       };
+      # restart on rebuild if the env file has changed
+      restartTriggers = [ cfg.environmentFile ];
+
       serviceConfig = {
         ExecStart = "${lib.getExe cfg.package} ${
           lib.cli.toCommandLineShellGNU { } (lib.recursiveUpdate cfg.settings { inherit blueprint-file; })
