From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] watcharr: init at 3.0.1
Date: Mon, 01 Jun 2026 15:40:20 +0000
Message-ID: <526755.patch.7362286e1e1e@nixpkgs.nixlore.dev>
In-Reply-To: <526755@nixpkgs.nixlore.dev>
References: <526755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526755/commits/7362286e1e1e8f0adba1d89d6ad8e3c5e1538022
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watcharr/package.nix | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/wa/watcharr/package.nix

diff --git a/pkgs/by-name/wa/watcharr/package.nix b/pkgs/by-name/wa/watcharr/package.nix
new file mode 100644
index 000000000000..d30b886f835e
--- /dev/null
+++ b/pkgs/by-name/wa/watcharr/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  nodejs,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "watcharr";
+  version = "3.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sbondCo";
+    repo = "Watcharr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C0KQQuT6+KtbsgqvGp+dhqEAlUDq/ZsdIr089h+cXHM=";
+  };
+
+  modRoot = "server";
+  vendorHash = "sha256-3JcOVWlnGnpvfcIvilMZPLBFLEmpwNbyJv41mQEnugs=";
+
+  subPackages = [ "." ];
+
+  # go-sqlite3 cgo build flag
+  env.CGO_CFLAGS = "-D_LARGEFILE64_SOURCE";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    mv $out/bin/Watcharr $out/bin/watcharr
+    wrapProgram $out/bin/watcharr \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]} \
+      --chdir ${finalAttrs.passthru.frontend}
+  '';
+
+  passthru = {
+    frontend = buildNpmPackage {
+      pname = "watcharr-frontend";
+      inherit (finalAttrs) src version;
+
+      npmDepsHash = "sha256-TKPgoHheA/9h/4VdRYeVw4zb5ZOBOATpUwM6jh26Tzo=";
+
+      installPhase = ''
+        runHook preInstall
+
+        npm prune --omit=dev
+
+        mkdir -p $out/ui
+        cp -r build/. node_modules package.json $out/ui/
+
+        runHook postInstall
+      '';
+    };
+
+    tests = {
+      inherit (nixosTests) watcharr;
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Self-hosted watched list for movies, TV shows, anime, and games";
+    homepage = "https://watcharr.app";
+    changelog = "https://github.com/sbondCo/Watcharr/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ miniharinn ];
+    mainProgram = "watcharr";
+    platforms = lib.platforms.linux;
+  };
+})
