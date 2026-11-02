From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dotnetCorePackages.fetchNupkg: add libxrandr, libxext to Avalonia.X11 runtime deps
Date: Mon, 02 Nov 2026 16:25:03 +0000
Message-ID: <582301.patch.879e0df6d2ac@nixpkgs.nixlore.dev>
In-Reply-To: <582301@nixpkgs.nixlore.dev>
References: <582301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582301/commits/879e0df6d2acc49b7eb484568cc06d853aaf946f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes window sizing issues
---
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 72d2f7d8fd44..2a1c791875aa 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -7,6 +7,8 @@
   libsm,
   libx11,
   libxcursor,
+  libxext,
+  libxrandr,
   stdenv,
   writeText,
 }:
@@ -60,7 +62,9 @@
             "${lib.getLib libice}" \
             "${lib.getLib libsm}" \
             "${lib.getLib libx11}" \
-            "${lib.getLib libxcursor}"
+            "${lib.getLib libxcursor}" \
+            "${lib.getLib libxext}" \
+            "${lib.getLib libxrandr}"
         '';
       }
     );
