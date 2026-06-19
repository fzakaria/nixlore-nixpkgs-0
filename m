From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] wip: fiduswriter: add necessary flags to start server
Date: Fri, 19 Jun 2026 10:45:25 +0000
Message-ID: <533259.patch.2610f08d7569@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/2610f08d756909ae80c8e8e31346b95d24945fc6
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiduswriter/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index 1719af5cbcb9..347e4a39efc0 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -131,7 +131,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
       "''${makeWrapperArgs[@]}"
 
     makeWrapper ${lib.getExe python3Packages.granian} $out/bin/fiduswriter-start \
-      --add-flags '--host ''${GRANIAN_HOST:-0.0.0.0} --port ''${GRANIAN_PORT:-8000} fiduswriter.asgi:application' \
+      --add-flags '\
+        --interface asgi \
+        --host ''${GRANIAN_HOST:-0.0.0.0} \
+        --port ''${GRANIAN_PORT:-8000} \
+        --access-log \
+        fiduswriter.asgi:application \
+      ' \
       "''${makeWrapperArgs[@]}"
   '';
 
