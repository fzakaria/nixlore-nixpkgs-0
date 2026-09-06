From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paseo-relay: init at 0-unstable-2026-08-22
Date: Sun, 06 Sep 2026 21:02:48 +0000
Message-ID: <560691.patch.96d88391315d@nixpkgs.nixlore.dev>
In-Reply-To: <560691@nixpkgs.nixlore.dev>
References: <560691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560691/commits/96d88391315de1ac42630cc859ceb297b7bb418c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paseo-relay/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/pa/paseo-relay/package.nix

diff --git a/pkgs/by-name/pa/paseo-relay/package.nix b/pkgs/by-name/pa/paseo-relay/package.nix
new file mode 100644
index 000000000000..3664be879be4
--- /dev/null
+++ b/pkgs/by-name/pa/paseo-relay/package.nix
@@ -0,0 +1,45 @@
+{
+  beamMinimal29Packages,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+let
+  beamPackages = beamMinimal29Packages.overrideScope (
+    final: prev: {
+      elixir = final.elixir_1_20;
+    }
+  );
+in
+beamPackages.mixRelease (finalAttrs: {
+  pname = "paseo-relay";
+  version = "0-unstable-2026-08-22";
+
+  src = fetchFromGitHub {
+    owner = "getpaseo";
+    repo = "paseo-relay";
+    rev = "3fc41c96c8c63f3a7109e832899cc57d473c4531";
+    hash = "sha256-53r3Mz1GCv5Vozbg02YfiGABn8HTvoao5R+4CxTKj3w=";
+  };
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    pname = "mix-deps-${finalAttrs.pname}";
+    inherit (finalAttrs) src version;
+    hash = "sha256-3J2C4XGqjdM0TYf+Vkv5/AY59tiKLVX81Gxrs9pvKuY=";
+  };
+
+  postInstall = ''
+    mv $out/bin/paseo_relay $out/bin/paseo-relay
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "A distributed, protocol-compatible relay for Paseo";
+    homepage = "https://github.com/getpaseo/paseo-relay";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ adamcstephens ];
+    mainProgram = "paseo-relay";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
