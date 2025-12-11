From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hurrycurry-server: init at 3.0.1
Date: Thu, 11 Dec 2025 09:12:59 +0000
Message-ID: <469843.patch.3d466bc9c958@nixpkgs.nixlore.dev>
In-Reply-To: <469843@nixpkgs.nixlore.dev>
References: <469843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469843/commits/3d466bc9c958610b5d16fb864ecf5261bcb1c68a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hurrycurry-server/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/hu/hurrycurry-server/package.nix

diff --git a/pkgs/by-name/hu/hurrycurry-server/package.nix b/pkgs/by-name/hu/hurrycurry-server/package.nix
new file mode 100644
index 000000000000..55cfddde7095
--- /dev/null
+++ b/pkgs/by-name/hu/hurrycurry-server/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  deno,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hurrycurry-server";
+  version = "3.0.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "hurrycurry";
+    repo = "hurrycurry";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HUxuM4H7DGn4DmxioUwBZN8+b6ro5JBWnqS3oBR4nH4=";
+  };
+
+  postPatch = ''
+    substituteInPlace server/src/main.rs \
+      --replace-fail '/usr/local/share/hurrycurry/data' "$out/share/hurrycurry/data"
+    # Don't rely on makefile to compile rust programs
+    substituteInPlace makefile \
+      --replace-fail 'target/release' "$out/bin"
+    patchShebangs --build data/recipes/anticurry.sed
+  '';
+
+  cargoHash = "sha256-7SzzVxw4r/+5s3cYP20vnSe/DWpcn1BCqMOt0T3865k=";
+
+  nativeBuildInputs = [ deno ];
+
+  # server/discover/src/main.rs:18:1 #![feature(never_type)]
+  env.RUSTC_BOOTSTRAP = true;
+
+  postBuild = ''
+    make all_data
+  '';
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  checkFlags = [ "--skip=test::packet_sender_verif" ];
+
+  dontUseCargoParallelTests = true; # Race condition in creating scoreboard
+
+  postInstall = ''
+    mkdir -p $out/share/hurrycurry
+    cp -r data $out/share/hurrycurry/
+    rm $out/share/hurrycurry/data/recipes/{default.js,anticurry.sed,*~}
+  '';
+
+  meta = {
+    description = "Cooperative 3D multiplayer game about cooking";
+    homepage = "https://hurrycurry.org";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ aleksana ];
+    mainProgram = "hurrycurry-server";
+  };
+})
