From: "Mahmoud Mazouz" <hello@fuzzypixelz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Substitute `_IMPORT_PREFIX` in WiresharkTargets-release.cmake
Date: Sun, 12 Oct 2025 09:08:54 +0000
Message-ID: <451278.patch.868aea392710@nixpkgs.nixlore.dev>
In-Reply-To: <451278@nixpkgs.nixlore.dev>
References: <451278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451278/commits/868aea3927105991ef3fc5ae151d0f24f76c7725
X-GitHub-Login: fuzzypixelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index a030ed2c47fe..7b8d0a010250 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -200,6 +200,8 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    substituteInPlace $dev/lib/cmake/wireshark/WiresharkTargets-release.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}" "$out"
   '';
 
   # This is done to remove some binary wrappers that wrapQtApps adds in *.app directories.
