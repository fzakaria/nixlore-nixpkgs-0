From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cplex: fix evaluation errors
Date: Sun, 02 Nov 2025 10:49:13 +0000
Message-ID: <457769.patch.b90c8db708d2@nixpkgs.nixlore.dev>
In-Reply-To: <457769@nixpkgs.nixlore.dev>
References: <457769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457769/commits/b90c8db708d283c180e0d57600db276bc2107537
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cplex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index a5443152fa36..2b3db6c8d96b 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -177,7 +177,7 @@ stdenv.mkDerivation rec {
     mainProgram = "cplex";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    platforms = [ "x86_64-linux" ];
+    platforms = if releasePath == null then [ ] else [ "x86_64-linux" ];
     maintainers = with maintainers; [ bfortz ];
   };
 }
