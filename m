From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmms: fix build against CMake >= 3.5
Date: Wed, 08 Oct 2025 11:01:31 +0000
Message-ID: <449868.patch.fdd32b03b72c@nixpkgs.nixlore.dev>
In-Reply-To: <449868@nixpkgs.nixlore.dev>
References: <449868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449868/commits/fdd32b03b72c2cd5a87449c29ac5f65c260b6200
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lmms/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
index d4c45a283603..d1ba49e3a71a 100644
--- a/pkgs/applications/audio/lmms/default.nix
+++ b/pkgs/applications/audio/lmms/default.nix
@@ -70,7 +70,10 @@ mkDerivation rec {
     })
   ];
 
-  cmakeFlags = [ "-DWANT_QT5=ON" ];
+  cmakeFlags = [
+    "-DWANT_QT5=ON"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
 
   meta = with lib; {
     description = "DAW similar to FL Studio (music production software)";
