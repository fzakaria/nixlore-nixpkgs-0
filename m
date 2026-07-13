From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nheko: add runtime support for kirigami
Date: Mon, 13 Jul 2026 12:03:59 +0000
Message-ID: <541422.patch.2e4127a4fab9@nixpkgs.nixlore.dev>
In-Reply-To: <541422@nixpkgs.nixlore.dev>
References: <541422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541422/commits/2e4127a4fab9207eb1a36e8003bf31abe8d15bd3
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nheko/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index 7ec43a36fed8..b7e785df56d6 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -21,6 +21,7 @@
   gst_all_1,
   libnice,
   qt6Packages,
+  kdePackages,
   fetchpatch,
   withVoipSupport ? stdenv.hostPlatform.isLinux,
 }:
@@ -91,6 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     libnice
   ];
 
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    kdePackages.kirigami
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "VOIP" withVoipSupport)
   ];
