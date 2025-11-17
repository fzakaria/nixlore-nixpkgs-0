From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/code-server: fix ignored socketMode option
Date: Mon, 17 Nov 2025 18:57:21 +0000
Message-ID: <462654.patch.1f2f2edc7b2e@nixpkgs.nixlore.dev>
In-Reply-To: <462654@nixpkgs.nixlore.dev>
References: <462654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462654/commits/1f2f2edc7b2ee34ae199c62b990f0968ad3e38e2
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/code-server.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
index 1f8defce5e22..2ee20e12853b 100644
--- a/nixos/modules/services/web-apps/code-server.nix
+++ b/nixos/modules/services/web-apps/code-server.nix
@@ -232,6 +232,9 @@ in
         + lib.optionalString (cfg.socket != null) ''
           --socket=${cfg.socket} \
         ''
+        + lib.optionalString (cfg.socketMode != null) ''
+          --socket-mode=${cfg.socketMode} \
+        ''
         + lib.optionalString (cfg.userDataDir != null) ''
           --user-data-dir=${cfg.userDataDir} \
         ''
