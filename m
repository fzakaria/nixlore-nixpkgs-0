From: "Steve Morin" <steve.morin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libtogl: init at 0.5.0
Date: Sat, 30 May 2026 22:18:33 +0000
Message-ID: <526149.patch.51475011544a@nixpkgs.nixlore.dev>
In-Reply-To: <526149@nixpkgs.nixlore.dev>
References: <526149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149/commits/51475011544add1c193f299ca5e93a800ccd1c3a
X-GitHub-Login: smorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtogl/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/li/libtogl/package.nix

diff --git a/pkgs/by-name/li/libtogl/package.nix b/pkgs/by-name/li/libtogl/package.nix
new file mode 100644
index 000000000000..a8dc9d27602c
--- /dev/null
+++ b/pkgs/by-name/li/libtogl/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libtogl";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "smorin";
+    repo = "toggle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JUs98p2FDWG4/0mh8LnX0UhPOKIuaBFBixqdnhjxGyM=";
+  };
+
+  cargoHash = "sha256-LO8dAvm9OegESxobknPBF5FrSCcQ29qNymPATWJ14z4=";
+
+  # Build only the FFI crate (produces the static + shared C library).
+  cargoBuildFlags = [
+    "-p"
+    "togl-ffi"
+  ];
+
+  # The crate's C smoke test shells out to a C compiler and a nested cargo
+  # build, which is impractical in the sandbox; the FFI surface is covered by
+  # the crate's Rust unit tests upstream.
+  doCheck = false;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # cargoInstallHook installs the built `libtogl.{a,so/dylib}` into $out/lib.
+  # Keep the shared library in $out (runtime); move the static library to $dev
+  # alongside the header and pkg-config file (development closure).
+  postInstall = ''
+    install -Dm444 "$out/lib/libtogl.a" -t "$dev/lib"
+    rm "$out/lib/libtogl.a"
+
+    # Install the committed header and pkg-config template from the fetched
+    # source, not the build dir — independent of whether build.rs regenerated
+    # the header during compilation.
+    install -Dm444 ${finalAttrs.src}/crates/togl-ffi/include/togl.h -t "$dev/include"
+
+    mkdir -p "$dev/lib/pkgconfig"
+    substitute ${finalAttrs.src}/crates/togl-ffi/togl.pc.in "$dev/lib/pkgconfig/togl.pc" \
+      --subst-var-by prefix "$dev" \
+      --subst-var-by version "${finalAttrs.version}"
+    # The header lives in $dev; the shared library lives in $out — point libdir there.
+    substituteInPlace "$dev/lib/pkgconfig/togl.pc" \
+      --replace-fail 'exec_prefix=''${prefix}' "exec_prefix=$out"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ABI-stable C library (libtogl) for toggling code comments across languages";
+    homepage = "https://github.com/smorin/toggle";
+    changelog = "https://github.com/smorin/toggle/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ smorin ];
+    pkgConfigModules = [ "togl" ];
+    platforms = lib.platforms.unix;
+  };
+})
