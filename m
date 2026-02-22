From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jupyter{,-all}: set pname and version
Date: Sun, 22 Feb 2026 13:25:02 +0000
Message-ID: <493027.patch.07e4a7a6be0b@nixpkgs.nixlore.dev>
In-Reply-To: <493027@nixpkgs.nixlore.dev>
References: <493027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493027/commits/07e4a7a6be0b46f038817b3478aa8d0cc3542f69
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
index 9b078be78a70..4e7c915fd920 100644
--- a/pkgs/applications/editors/jupyter/default.nix
+++ b/pkgs/applications/editors/jupyter/default.nix
@@ -14,8 +14,10 @@ let
       makeWrapperArgs = [ "--prefix JUPYTER_PATH : ${jupyterPath}" ];
     }).overrideAttrs
       (oldAttrs: {
+        inherit (python3.pkgs.notebook) version;
+        pname = "jupyter";
         meta = oldAttrs.meta // {
-          mainProgram = "jupyter-notebook";
+          mainProgram = "jupyter";
         };
       });
 in
