From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dxx-rebirth: fix update script
Date: Sat, 21 Nov 2026 18:29:00 +0000
Message-ID: <591402.patch.271ed9dee8cd@nixpkgs.nixlore.dev>
In-Reply-To: <591402@nixpkgs.nixlore.dev>
References: <591402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591402/commits/271ed9dee8cd1ee9a5d951fbe40b4258cd7c22d8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/dx/dxx-rebirth/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dx/dxx-rebirth/package.nix b/pkgs/by-name/dx/dxx-rebirth/package.nix
index 30c35c5c394b..209f12f0cf24 100644
--- a/pkgs/by-name/dx/dxx-rebirth/package.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation {
     install -Dm644 -t $out/share/doc/dxx-rebirth *.txt
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater {
+    # The latest tag is too old to be found by deepening a shallow clone
+    shallowClone = false;
+  };
 
   meta = {
     description = "Source Port of the Descent 1 and 2 engines";
