From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/75] nixos/synapse: lib.any -> lib.elem
Date: Mon, 22 Sep 2025 23:31:16 +0000
Message-ID: <445357.patch.4d1c9cff4770@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/4d1c9cff4770f2b6038b667bfdbbd7ecbaec6ff4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/synapse.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index a940d5a866b9..d3fff23b5caf 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -1348,8 +1348,7 @@ in
               )
               && listenerSupportsResource "replication" listener
               && (
-                lib.hasAttr "host" main
-                && lib.any (bind: bind == main.host || bind == "0.0.0.0" || bind == "::") listener.bind_addresses
+                lib.hasAttr "host" main && lib.elem [ main.host "0.0.0.0" "::" ] listener.bind_addresses
                 || lib.hasAttr "path" main
               )
             ) null cfg.settings.listeners;
