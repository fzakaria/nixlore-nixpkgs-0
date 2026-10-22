From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.fetchNupkg: add libxcursor to Avalonia.X11 runtime deps
Date: Thu, 22 Oct 2026 23:10:36 +0000
Message-ID: <577560.patch.e7a2a944a039@nixpkgs.nixlore.dev>
In-Reply-To: <577560@nixpkgs.nixlore.dev>
References: <577560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577560/commits/e7a2a944a039097784aa95bb12a0498c3971907b
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avalonia's X11 backend uses libXcursor to load the system cursor theme.
Without libXcursor on the runtime library path, applications fall back to
the legacy X11 core font cursor.

Add libxcursor to the Avalonia.X11 setup hook so applications using the
NuGet package get it automatically instead of having to add it to
runtimeDeps themselves.

Resolves #577413.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 33f3daf1de8f..72d2f7d8fd44 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -6,6 +6,7 @@
   libice,
   libsm,
   libx11,
+  libxcursor,
   stdenv,
   writeText,
 }:
@@ -58,7 +59,8 @@
           prependToVar dotnetRuntimeDeps \
             "${lib.getLib libice}" \
             "${lib.getLib libsm}" \
-            "${lib.getLib libx11}"
+            "${lib.getLib libx11}" \
+            "${lib.getLib libxcursor}"
         '';
       }
     );
