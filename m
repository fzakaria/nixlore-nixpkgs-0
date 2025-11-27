From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kani: init at 0.67.0
Date: Thu, 27 Nov 2025 19:37:23 +0000
Message-ID: <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
In-Reply-To: <465718@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718/commits/c329ef2ad6651b5fe087442cb3f8f39d253ab857
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kani/package.nix | 50 ++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ka/kani/package.nix

diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
new file mode 100644
index 000000000000..4781539834fb
--- /dev/null
+++ b/pkgs/by-name/ka/kani/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  makeBinaryWrapper,
+  patchelf,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kani";
+  version = "0.67.0";
+
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    pname = "kani-verifier";
+    inherit (finalAttrs) version;
+    hash = "sha256-m0khwmHJAiEtICN/f2IE70A2/0JNKwaL3so429YtdOY=";
+  };
+  cargoHash = "sha256-KAFLA97yi74riDkBO3EJ9Uv6SdVQrJ1wLNJ68Jf9yWk=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+  buildInputs = [
+    patchelf
+  ];
+
+  # Kani's builtin solution for patching binaries on Nix relies on NIX_CC being present.
+  preFixup = ''
+    for file in $out/bin/* ; do
+      wrapProgram $file --set NIX_CC $NIX_CC --prefix PATH : ${lib.makeBinPath [ patchelf ]}
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A bit-precise model checker for Rust";
+    homepage = "https://github.com/model-checking/kani";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ sandarukasa ];
+    changelog = "https://github.com/model-checking/kani/releases/tag/kani-${finalAttrs.version}";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "kani";
+  };
+})
