From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/75] maubot: lib.concatLists map -> lib.concatMap
Date: Mon, 22 Sep 2025 23:31:37 +0000
Message-ID: <445357.patch.efbc0beb2cc1@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/efbc0beb2cc1d089d246f4cc7e5f7dec7af7e0d7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/maubot/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/maubot/wrapper.nix b/pkgs/tools/networking/maubot/wrapper.nix
index 8a85905f9c0a..0cf06179a770 100644
--- a/pkgs/tools/networking/maubot/wrapper.nix
+++ b/pkgs/tools/networking/maubot/wrapper.nix
@@ -16,7 +16,7 @@ let
     }:
     let
       plugins' = plugins unwrapped.plugins;
-      extraPythonPackages = builtins.concatLists (map (p: p.propagatedBuildInputs or [ ]) plugins');
+      extraPythonPackages = builtins.concatMap (p: p.propagatedBuildInputs or [ ]) plugins';
     in
     symlinkJoin {
       name = "${unwrapped.pname}-with-plugins-${unwrapped.version}";
