From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gamescope-kbm: init at 0-unstable-2026-03-11
Date: Wed, 20 May 2026 19:46:02 +0000
Message-ID: <522351.patch.f0bf4bbba319@nixpkgs.nixlore.dev>
In-Reply-To: <522351@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351/commits/f0bf4bbba319adec0256c2f2606bba851184136c
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope-kbm/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamescope-kbm/package.nix

diff --git a/pkgs/by-name/ga/gamescope-kbm/package.nix b/pkgs/by-name/ga/gamescope-kbm/package.nix
new file mode 100644
index 000000000000..d4952e9b21a6
--- /dev/null
+++ b/pkgs/by-name/ga/gamescope-kbm/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  gamescope,
+}:
+
+gamescope.overrideAttrs (
+  _finalAttrs: previousAttrs: {
+    pname = "gamescope-kbm";
+    version = "0-unstable-2026-03-11";
+
+    __structuredAttrs = true;
+
+    # This fork is pinned to a PartyDeck commit and does not follow
+    # ValveSoftware/gamescope releases.
+    # nixpkgs-update: no auto update
+    src = fetchFromGitHub {
+      owner = "partydeck";
+      repo = "gamescope";
+      rev = "074c4f6f6f07d473af995717cc647e43efef741c";
+      fetchSubmodules = true;
+      hash = "sha256-IHxM1j2HMf5hC2GjTq4fI3qs3ev/AFwP2CPcyF6203o=";
+    };
+
+    mesonFlags = previousAttrs.mesonFlags ++ [
+      (lib.mesonOption "benchmark" "disabled")
+      (lib.mesonOption "input_emulation" "disabled")
+    ];
+
+    # Reuse upstream gamescope fixups, but apply them to the renamed binary.
+    postInstall = ''
+      mv $out/bin/gamescope $out/bin/gamescope-kbm
+    ''
+    +
+      builtins.replaceStrings [ "$out/bin/gamescope" ] [ "$out/bin/gamescope-kbm" ]
+        previousAttrs.postInstall;
+
+    # Do not inherit gamescope's update script for ValveSoftware/gamescope.
+    passthru = { };
+
+    meta = previousAttrs.meta // {
+      description = "Gamescope fork with keyboard and mouse device filtering support";
+      homepage = "https://github.com/partydeck/gamescope";
+      mainProgram = "gamescope-kbm";
+      maintainers = [ lib.maintainers.imalison ];
+    };
+  }
+)
