From: "DuskyElf" <duskyelf.dev+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] t3code: use home as the desktop backend working directory
Date: Sun, 06 Dec 2026 04:59:44 +0000
Message-ID: <598204.patch.2013021bbcc6@nixpkgs.nixlore.dev>
In-Reply-To: <598204@nixpkgs.nixlore.dev>
References: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204/commits/2013021bbcc693f5f176216e713ac0b4c308946a
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from #575673 (only the backendCwd hunk; the vite host
hunk is obsolete since upstream defaults to 127.0.0.1 at v0.1.14).

Assisted-by: T3 Code (opencode-go/muse-spark-1.3-contributor)
Co-authored-by: Merrkry <merrkry@tsubasa.moe>
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 56896bdc7233..16937c010f74 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -65,6 +65,12 @@ stdenv.mkDerivation (
     };
 
     postPatch = ''
+      # Generic Electron treats this store installation as unpackaged, so the
+      # backend would otherwise use the read-only application root as its cwd.
+      substituteInPlace apps/desktop/src/app/DesktopEnvironment.ts \
+        --replace-fail 'backendCwd: input.isPackaged ? homeDirectory : appRoot,' \
+                       'backendCwd: homeDirectory,'
+
       # Upstream already defaults the web dev server host to 127.0.0.1 since
       # v0.1.14 (apps/web/vite.config.ts), so no substitution is needed here.
       mkdir -p .generated/third-party-licenses/spdx/v3.28.0
