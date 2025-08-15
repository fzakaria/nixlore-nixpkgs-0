From: "Vince Rose" <vrose04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starkiller: init at 3.0.1
Date: Fri, 15 Aug 2025 21:30:48 +0000
Message-ID: <434083.patch.79d6b181c9d7@nixpkgs.nixlore.dev>
In-Reply-To: <434083@nixpkgs.nixlore.dev>
References: <434083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434083/commits/79d6b181c9d75ce6baaccfe2d05a032e1b713bd7
X-GitHub-Login: vinnybod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Farid Zakaria <farid.m.zakaria@gmail.com>
---
 pkgs/by-name/st/starkiller/package.nix | 66 ++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/st/starkiller/package.nix

diff --git a/pkgs/by-name/st/starkiller/package.nix b/pkgs/by-name/st/starkiller/package.nix
new file mode 100644
index 000000000000..9fa96aab6211
--- /dev/null
+++ b/pkgs/by-name/st/starkiller/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  nodejs_24,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "starkiller";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "bc-security";
+    repo = "starkiller";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+q+toH5AvIdFPOY0Q06lWDlPrhIpEnukV+8JlwDZVPE=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-fkpYRnBEM/nUtdqnWMb7Trqa5SnCrdX7RUYgd73RGFE=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Copying the workaround from
+    # https://github.com/NixOS/nixpkgs/pull/386706
+    pushd node_modules/vue-demi
+    yarn run postinstall
+    popd
+
+    yarn --offline build
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    mkdir $out
+    cp -r dist/** $out
+  '';
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    # Needed for executing package.json scripts
+    nodejs_24
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/BC-SECURITY/Starkiller";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    description = "Web UI for Empire";
+    maintainers = with lib.maintainers; [
+      fzakaria
+      vrose
+    ];
+  };
+})
