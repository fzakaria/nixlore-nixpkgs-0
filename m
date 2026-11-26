From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4-qt: skip gui tests on darwin
Date: Thu, 26 Nov 2026 02:24:41 +0000
Message-ID: <593399.patch.5f96e243b95b@nixpkgs.nixlore.dev>
In-Reply-To: <593399@nixpkgs.nixlore.dev>
References: <593399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593399/commits/5f96e243b95bcca9f48e804433e4e0dd0f4ab564
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmission_4/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index 100ab7a2688b..705db8db3067 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -101,6 +101,11 @@ stdenv.mkDerivation (
     __structuredAttrs = true;
     doCheck = true;
 
+    # These tests fail in darwin sandbox.
+    checkFlags = optionals (stdenv.hostPlatform.isDarwin && enableQt) [
+      "ARGS=-E '^QT[.](add-data|main-window|dbus-interop)$$'"
+    ];
+
     patches = [
       ./0001-Skip-bundle-fixup.patch
     ];
