From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] maubot: lib.concatLists map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:12:50 +0000
Message-ID: <455788.patch.093284b8283c@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/093284b8283cada79decbd56384e05075cb528f8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/maubot/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/maubot/wrapper.nix b/pkgs/tools/networking/maubot/wrapper.nix
index db2823e17eaa..0af9835fe066 100644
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
