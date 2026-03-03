From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/calibre-web: fix ReadWritePaths when dataDir or calibreLibrary is set
Date: Tue, 03 Mar 2026 11:47:03 +0000
Message-ID: <496185.patch.e08cc214fb79@nixpkgs.nixlore.dev>
In-Reply-To: <496185@nixpkgs.nixlore.dev>
References: <496185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496185/commits/e08cc214fb790307feeccb3e1888219e62995a24
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/calibre-web.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index c452f25b7984..85e0348ed78a 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -187,6 +187,9 @@ in
 
           NoNewPrivileges = true;
           ProtectSystem = "strict";
+          ReadWritePaths =
+            lib.optional (lib.hasPrefix "/" cfg.dataDir) cfg.dataDir
+            ++ lib.optional (cfg.options.calibreLibrary != null) cfg.options.calibreLibrary;
           PrivateTmp = true;
           PrivateDevices = true;
           PrivateIPC = true;
