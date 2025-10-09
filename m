From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipal: init at 3.4.0
Date: Thu, 09 Oct 2025 10:04:55 +0000
Message-ID: <450234.patch.613040482bb0@nixpkgs.nixlore.dev>
In-Reply-To: <450234@nixpkgs.nixlore.dev>
References: <450234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450234/commits/613040482bb04cf2065974fefc1ea8bb249f115a
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add updatescript and versionCheck
in contribution to #81418
---
 pkgs/by-name/pi/pipal/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipal/package.nix

diff --git a/pkgs/by-name/pi/pipal/package.nix b/pkgs/by-name/pi/pipal/package.nix
new file mode 100644
index 000000000000..7a92196c43f5
--- /dev/null
+++ b/pkgs/by-name/pi/pipal/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ruby,
+  runtimeShell,
+  gitUpdater,
+  versionCheckHook,
+}:
+let
+  rubyEnv = ruby.withPackages (ps: with ps; [ levenshtein-ffi ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pipal";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "digininja";
+    repo = "pipal";
+    tag = finalAttrs.version;
+    hash = "sha256-t513Mn+62hN1K5r6Ppe2kA46YUHGYqyY5/SCRNn/8I0="; # fix with real hash
+  };
+
+  buildInputs = [
+    rubyEnv
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/pipal}
+
+    install -dm 755 "$out/bin"
+    install -dm 755 "$out/share/pipal"
+
+    cp -a * "$out/share/pipal/"
+    cat > $out/bin/pipal <<EOF
+    #!${runtimeShell} -eu
+    exec ${rubyEnv}/bin/ruby "$out/share/pipal/pipal.rb" "\$@"
+    EOF
+    chmod +x $out/bin/pipal
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Password analyser that identify security weaknesses";
+    homepage = "https://digi.ninja/projects/pipal.php";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.cc-by-nc-sa-20;
+    maintainers = with lib.maintainers; [ makefu ];
+    mainProgram = "pipal";
+  };
+})
