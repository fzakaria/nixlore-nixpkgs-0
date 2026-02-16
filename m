From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: fix darwin build
Date: Mon, 16 Feb 2026 13:58:24 +0000
Message-ID: <491046.patch.709dff16c9fc@nixpkgs.nixlore.dev>
In-Reply-To: <491046@nixpkgs.nixlore.dev>
References: <491046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491046/commits/709dff16c9fc37138e0ba0dbc4de972adaad0264
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index f22c94fd115e..07a3b15eff0b 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -26,6 +26,8 @@ buildDotnetModule rec {
 
   sourceRoot = "${src.name}/Source";
 
+  env.AVALONIA_TELEMETRY_OPTOUT = "1";
+
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
