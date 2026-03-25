From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/imaginary: restart on OOMKill
Date: Wed, 25 Mar 2026 19:29:52 +0000
Message-ID: <503481.patch.fba11df3ac34@nixpkgs.nixlore.dev>
In-Reply-To: <503481@nixpkgs.nixlore.dev>
References: <503481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503481/commits/fba11df3ac34473ecdb821ac46954634abf39c02
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/imaginary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
index 3b4fd07d56e0..abb53432373b 100644
--- a/nixos/modules/services/networking/imaginary.nix
+++ b/nixos/modules/services/networking/imaginary.nix
@@ -94,6 +94,7 @@ in
                 );
           in
           "${pkgs.imaginary}/bin/imaginary ${utils.escapeSystemdExecArgs args}";
+        Restart = "on-failure";
         ProtectProc = "invisible";
         BindReadOnlyPaths = lib.optional (cfg.settings ? mount) cfg.settings.mount;
         CapabilityBoundingSet = if cfg.port < 1024 then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
