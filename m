From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] tt-metal: fix cmake4
Date: Sun, 21 Sep 2025 00:32:13 +0000
Message-ID: <444813.patch.62a2ad1a0346@nixpkgs.nixlore.dev>
In-Reply-To: <444813@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813/commits/62a2ad1a0346b55a469494fef36d2061177903cc
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index db4ac3fc1316..e3bd0cb73278 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
     (lib.cmakeFeature "VERSION_NUMERIC" finalAttrs.version)
     (lib.cmakeBool "ENABLE_TRACY" true)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
   preConfigure = ''
