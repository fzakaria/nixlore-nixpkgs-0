From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hedgedoc: document that sqlite only works if the path is under /var/lib/hedgedoc
Date: Wed, 23 Sep 2026 11:53:39 +0000
Message-ID: <566159.patch.c032e3eadfe5@nixpkgs.nixlore.dev>
In-Reply-To: <566159@nixpkgs.nixlore.dev>
References: <566159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566159/commits/c032e3eadfe5d5854b56dffc5191dc29a7724bf8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/hedgedoc.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 646eb1f79d09..46df01130b23 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -160,11 +160,14 @@ in
             description = ''
               Specify the configuration for sequelize.
               HedgeDoc supports `mysql`, `postgres`, `sqlite` and `mssql`.
-              See <https://sequelize.readthedocs.io/en/v3/>
-              for more information.
+              See <https://sequelize.readthedocs.io/en/v3/> for more information.
 
               ::: {.note}
-                The relevant parts will be overriden if you set {option}`dbURL`.
+              The relevant parts will be overridden if you set {option}`dbURL`.
+              :::
+
+              ::: {.note}
+              The `sqlite` backend only supports paths under `/var/lib/hedgedoc`.
               :::
             '';
           };
