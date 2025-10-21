From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bentopdf: init at 1.11.2
Date: Tue, 21 Oct 2025 14:08:56 +0000
Message-ID: <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
In-Reply-To: <454213@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213/commits/fe8255d90ba5c8cc1ebd084d7bd63da441ba5811
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/be/bentopdf/package.nix

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
new file mode 100644
index 000000000000..5d08af454e0c
--- /dev/null
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage (finalAttrs: {
+  version = "1.11.2";
+  pname = "bentopdf";
+
+  src = fetchFromGitHub {
+    owner = "alam00000";
+    repo = "bentopdf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-br4My0Q4zoA+ZIrXM4o4oQjZ7IpSdwg+iKiAUdc2B/s=";
+  };
+  npmDepsHash = "sha256-UNNNYO7e7qdumI0/ka2ieFZzKURPl1V3981vHCPcVfY=";
+
+  npmBuildScript = "build";
+  npmBuildFlags = [
+    "--"
+    "--mode"
+    "production"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r dist/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Privacy-first PDF toolkit";
+    mainProgram = "bentopdf";
+    homepage = "https://bentopdf.com";
+    changelog = "https://github.com/alam00000/bentopdf/releases";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
