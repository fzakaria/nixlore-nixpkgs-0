From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pgsql-tools: fix eval on unsupported systems
Date: Mon, 10 Aug 2026 14:31:05 +0000
Message-ID: <551162.patch.443c374ee1c7@nixpkgs.nixlore.dev>
In-Reply-To: <551162@nixpkgs.nixlore.dev>
References: <551162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551162/commits/443c374ee1c7921b6cd14aa9144cbf590aea42db
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsql-tools/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
index 8a1675a76b8a..629482dc9051 100644
--- a/pkgs/by-name/pg/pgsql-tools/package.nix
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -77,7 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Backend service for PostgreSQL server tools, offering features such as connection management, query execution with result set handling, and language service support via the VS Code protocol";
     changelog = "https://github.com/microsoft/pgsql-tools/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
     maintainers = with lib.maintainers; [ liberodark ];
     mainProgram = "ossdbtoolsservice_main";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
