From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcoredbg: fix cmake 4 compatibility
Date: Wed, 08 Oct 2025 14:40:35 +0000
Message-ID: <449951.patch.5f5e34615632@nixpkgs.nixlore.dev>
In-Reply-To: <449951@nixpkgs.nixlore.dev>
References: <449951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449951/commits/5f5e346156326ed61bb54e5038a1f668db8022b2
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcoredbg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
index fe5883c70264..cae4d9fc160f 100644
--- a/pkgs/by-name/ne/netcoredbg/package.nix
+++ b/pkgs/by-name/ne/netcoredbg/package.nix
@@ -52,6 +52,9 @@ let
       "-DCORECLR_DIR=${coreclr-src}/src/coreclr"
       "-DDOTNET_DIR=${dotnet-sdk}/share/dotnet"
       "-DBUILD_MANAGED=0"
+      # CMake 4 dropped support of versions lower than 3.5,
+      # versions lower than 3.10 are deprecated.
+      "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
     ];
   };
 
