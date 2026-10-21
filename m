From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: fix evaluation warnings
Date: Wed, 21 Oct 2026 22:29:37 +0000
Message-ID: <577071.patch.3974a4dde456@nixpkgs.nixlore.dev>
In-Reply-To: <577071@nixpkgs.nixlore.dev>
References: <577071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577071/commits/3974a4dde456f586b218e4700f26886f6f4e225e
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 6376dbd1adbe..46f7e7892743 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -772,7 +772,7 @@ in
     services.kanidm = {
       unix.settings.version = "2";
       server.settings.version = "2";
-      server.settings.migration_path = entryManagementDir;
+      server.settings.migration_path = "${entryManagementDir}";
     };
 
     assertions =
