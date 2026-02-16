From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] mir: hardcode update script file path
Date: Mon, 16 Feb 2026 21:16:03 +0000
Message-ID: <491160.patch.4799c4d297b1@nixpkgs.nixlore.dev>
In-Reply-To: <491160@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160/commits/4799c4d297b1faa8dc2c85e993cf376c1f1813ab
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `__curPos.file` computation with a hardcoded path. The update
script already runs from the nixpkgs root, so the path is stable.
---
 pkgs/servers/mir/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index b9e7c4e3a3f6..abe64a6559d2 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -272,7 +272,7 @@ stdenv.mkDerivation (
             # Have to double-wrap it...
             installPhase = oa.installPhase + ''
               wrapProgram $out/bin/update-source-version \
-                --add-flag '--file=${lib.strings.removeSuffix "/common.nix" __curPos.file}/default.nix'
+                --add-flag '--file=pkgs/servers/mir/default.nix'
             '';
           });
         in
