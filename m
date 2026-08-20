From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: fix build without systemd
Date: Thu, 20 Aug 2026 16:57:16 +0000
Message-ID: <554740.patch.b09dbbd990cd@nixpkgs.nixlore.dev>
In-Reply-To: <554740@nixpkgs.nixlore.dev>
References: <554740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554740/commits/b09dbbd990cddc7a96926e4b6ec7b4f23e11285d
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index 3dfd4067399f..11c143028d0b 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -112,6 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
     (mesonOption "systemdsystemunitdir" (
       if withSystemd then "${placeholder "out"}/etc/systemd/system" else "no"
     ))
+    (mesonOption "systemdsystemgeneratordir" (
+      if withSystemd then "${placeholder "out"}/lib/systemd/system-generators" else "no"
+    ))
     # to enable link-local connections
     (mesonOption "udev_dir" "${placeholder "out"}/lib/udev")
     (mesonOption "dbus_conf_dir" "${placeholder "out"}/share/dbus-1/system.d")
