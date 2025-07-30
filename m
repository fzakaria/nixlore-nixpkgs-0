From: "Jhonas Wernery" <jhonas.wernery@mnxsolutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/garage: set LimitNOFILE (#429633)
Date: Wed, 30 Jul 2025 16:56:00 +0000
Message-ID: <429643.patch.4b555c184bf6@nixpkgs.nixlore.dev>
In-Reply-To: <429643@nixpkgs.nixlore.dev>
References: <429643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429643/commits/4b555c184bf6f0859fc62d2976e187dfb5da5ba8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses 42000, see:
https://garagehq.deuxfleurs.fr/documentation/cookbook/systemd/

(cherry picked from commit 92b504d2ff54385af14a1be2af7aedeb075bfba2)
---
 nixos/modules/services/web-servers/garage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index a71ba2378c44..919bdfa36718 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -147,6 +147,8 @@ in
           NoNewPrivileges = true;
           EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
           ReadWritePaths = lib.filter (x: !(isDefault x)) (lib.flatten [ paths ]);
+          # Upstream recommendation https://garagehq.deuxfleurs.fr/documentation/cookbook/systemd/
+          LimitNOFILE = 42000;
         };
       environment = {
         RUST_LOG = lib.mkDefault "garage=${cfg.logLevel}";
