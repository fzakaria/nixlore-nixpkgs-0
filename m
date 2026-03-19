From: "axunes" <axunes@axunes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quake-shareware: init at 1.06
Date: Thu, 19 Mar 2026 00:16:26 +0000
Message-ID: <501176.patch.0ecfaffed1fe@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176/commits/0ecfaffed1fe68a74a6eedad676c3593f02a274c
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quake-shareware/package.nix | 74 +++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/qu/quake-shareware/package.nix

diff --git a/pkgs/by-name/qu/quake-shareware/package.nix b/pkgs/by-name/qu/quake-shareware/package.nix
new file mode 100644
index 000000000000..0c8f5a693b9f
--- /dev/null
+++ b/pkgs/by-name/qu/quake-shareware/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  libarchive,
+  fetchurl,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "pak0.pak";
+  version = "1.06";
+
+  src = fetchurl {
+    url = "https://github.com/Jason2Brownlee/QuakeOfficialArchive/raw/main/bin/quake106.zip";
+    hash = "sha256-7GydNLGuAlKsAGYEW2YRp5GcKg14o6Ztk4eo9ZdVMjk=";
+    meta.license = {
+      url = "https://github.com/id-Software/Quake/raw/master/WinQuake/data/SLICNSE.TXT";
+      free = false;
+      redistributable = true;
+    };
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ libarchive ];
+
+  outputHash = "sha256-NanFXl5aKEoVmtKmLg6N7yPYKVYf4vVOtALbwKmpRq8=";
+
+  unpackPhase = ''
+    runHook preUnpack
+    bsdtar xf "$src" resource.1
+    bsdtar xf resource.1 ID1/PAK0.PAK
+    runHook postUnpack
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    cp ID1/PAK0.PAK "$out"
+    runHook postInstall
+  '';
+
+  # to be used in source port expressions
+  passthru.id1 = stdenvNoCC.mkDerivation {
+    pname = "quake-shareware-id1";
+    version = "1.06";
+
+    dontUnpack = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm644 ${finalAttrs.finalPackage} "$out/id1/pak0.pak"
+      runHook postInstall
+    '';
+
+    outputHashMode = "recursive";
+    outputHash = "sha256-jalaua2KY3J7ULVfPjHxKLvuUL3xyhwtEQfW3o1vqdc=";
+  };
+
+  meta = {
+    description = "Quake episode 1, shareware";
+    longDescription = ''
+      Original shareware distribution of Quake episode 1.
+      A Quake source port is required to play.
+      If you wish to use mods or the full version of the game,
+      you can symlink pak0.pak to your own quake folder.
+    '';
+    homepage = "https://bethesda.net/en/game/quake";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ axunes ];
+  };
+})
