From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvdpau-va-gl: fix build with cmake4
Date: Tue, 07 Oct 2025 08:13:27 +0000
Message-ID: <449409.patch.1aaad1adbe24@nixpkgs.nixlore.dev>
In-Reply-To: <449409@nixpkgs.nixlore.dev>
References: <449409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449409/commits/1aaad1adbe24fafeeb30b50070ff9e239314ba2b
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvdpau-va-gl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index 7741308d9dc1..80e97c1d9ae3 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
     libGLU
   ];
 
+  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
+
   doCheck = false; # fails. needs DRI access
 
   meta = with lib; {
