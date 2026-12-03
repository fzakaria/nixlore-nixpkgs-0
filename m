From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync-time-backup: init at 1.1.5-unstable-2025-05-27
Date: Thu, 03 Dec 2026 18:03:26 +0000
Message-ID: <597149.patch.e508b0479637@nixpkgs.nixlore.dev>
In-Reply-To: <597149@nixpkgs.nixlore.dev>
References: <597149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597149/commits/e508b0479637de48689dfe10440e32346298c965
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsync-time-backup/package.nix | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsync-time-backup/package.nix

diff --git a/pkgs/by-name/rs/rsync-time-backup/package.nix b/pkgs/by-name/rs/rsync-time-backup/package.nix
new file mode 100644
index 000000000000..a518deee04c6
--- /dev/null
+++ b/pkgs/by-name/rs/rsync-time-backup/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  bash,
+  coreutils,
+  findutils,
+  gawk,
+  gnugrep,
+  gnused,
+  openssh,
+  procps,
+  perl,
+  rsync,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rsync-time-backup";
+  version = "1.1.5-unstable-2025-05-27";
+
+  src = fetchFromGitHub {
+    owner = "laurent22";
+    repo = "rsync-time-backup";
+    rev = "9b3ea2d41036bcebb8da4564cab35b5019a552cd";
+    hash = "sha256-leIGz/DM5R4nBDqFActgs+wY6HwarOqpyCr9O3oVx/M=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [ bash ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 rsync_tmbackup.sh $out/bin/rsync_tmbackup
+
+    sed -i '1a export PATH="${
+      lib.makeBinPath (
+        [
+          coreutils
+          findutils
+          gawk
+          gnugrep
+          gnused
+          openssh
+          rsync
+        ]
+        ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ procps ]
+        ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ perl ]
+      )
+    }:$PATH"' $out/bin/rsync_tmbackup
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Time Machine style backup with rsync";
+    homepage = "https://github.com/laurent22/rsync-time-backup";
+    mainProgram = "rsync_tmpbackup";
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
