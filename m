From: "MiyakoMeow" <110924386+MiyakoMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] continue-cli: init at 1.5.11
Date: Thu, 13 Nov 2025 20:53:52 +0000
Message-ID: <461363.patch.5c2ba45132be@nixpkgs.nixlore.dev>
In-Reply-To: <461363@nixpkgs.nixlore.dev>
References: <461363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461363/commits/5c2ba45132bea7b0b7c79650ca3031235adc12cd
X-GitHub-Login: brightmeows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/continue-cli/package.nix | 51 ++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/co/continue-cli/package.nix

diff --git a/pkgs/by-name/co/continue-cli/package.nix b/pkgs/by-name/co/continue-cli/package.nix
new file mode 100644
index 000000000000..ec7a3807f838
--- /dev/null
+++ b/pkgs/by-name/co/continue-cli/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  nodejs,
+  fetchurl,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "continue-cli";
+  version = "1.5.11";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/@continuedev/cli/-/cli-${finalAttrs.version}.tgz";
+    hash = "sha256-mngKWY7LzekFqM+hRZAj/PbxlHzESnFM+6bMU2yOMF4=";
+  };
+
+  nativeBuildInputs = [ nodejs ];
+
+  unpackPhase = ''
+    mkdir -p $out/lib
+    cd $out/lib
+    tar -xzf $src
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/node_modules/@continuedev
+    mv $out/lib/package $out/lib/node_modules/@continuedev/cli
+
+    mkdir -p $out/bin
+    cat > $out/bin/cn <<EOF
+    #!/bin/sh
+    exec ${nodejs}/bin/node $out/lib/node_modules/@continuedev/cli/dist/cn.js "\$@"
+    EOF
+
+    chmod +x $out/bin/cn
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Continue CLI";
+    homepage = "https://continue.dev";
+    changelog = "https://changelog.continue.dev";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ MiyakoMeow ];
+    mainProgram = "cn";
+    platforms = lib.platforms.all;
+  };
+})
