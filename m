From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drone-runner-exec: drop
Date: Mon, 20 Jul 2026 10:34:17 +0000
Message-ID: <543796.patch.b92c10a8eaf4@nixpkgs.nixlore.dev>
In-Reply-To: <543796@nixpkgs.nixlore.dev>
References: <543796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543796/commits/b92c10a8eaf4c49fc0d97e393ff8b1ee626f98f5
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is archived upstream, since 2022-10-06.
---
 pkgs/by-name/dr/drone-runner-exec/package.nix | 28 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/dr/drone-runner-exec/package.nix

diff --git a/pkgs/by-name/dr/drone-runner-exec/package.nix b/pkgs/by-name/dr/drone-runner-exec/package.nix
deleted file mode 100644
index 0786230cc586..000000000000
--- a/pkgs/by-name/dr/drone-runner-exec/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule {
-  pname = "drone-runner-exec";
-  version = "unstable-2020-04-19";
-
-  src = fetchFromGitHub {
-    owner = "drone-runners";
-    repo = "drone-runner-exec";
-    rev = "c0a612ef2bdfdc6d261dfbbbb005c887a0c3668d";
-    sha256 = "sha256-0UIJwpC5Y2TQqyZf6C6neICYBZdLQBWAZ8/K1l6KVRs=";
-  };
-
-  vendorHash = "sha256-ypYuQKxRhRQGX1HtaWt6F6BD9vBpD8AJwx/4esLrJsw=";
-
-  meta = {
-    description = "Drone pipeline runner that executes builds directly on the host machine";
-    homepage = "https://github.com/drone-runners/drone-runner-exec";
-    # https://polyformproject.org/licenses/small-business/1.0.0/
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ mic92 ];
-    mainProgram = "drone-runner-exec";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 92910ed3e139..d5b226c8d266 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -681,6 +681,7 @@ mapAliases {
   dotnetfx40 = throw "'dotnetfx40' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
   dotty = throw "'dotty' has been renamed to/replaced by 'scala_3'"; # Converted to throw 2025-10-27
   dovecot_fts_xapian = throw "'dovecot_fts_xapian' has been removed because it was unmaintained in Nixpkgs. Consider using dovecot-fts-flatcurve instead"; # Added 2025-08-16
+  drone-runner-exec = throw "'drone-runner-exec' has been removed as it was deprecated and archived upstream."; # Added 2026-07-20
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
   dtv-scan-tables_linuxtv = throw "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   dtv-scan-tables_tvheadend = throw "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
