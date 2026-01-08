From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credo: init at 1.7.15
Date: Thu, 08 Jan 2026 09:43:35 +0000
Message-ID: <478013.patch.e6a92116be23@nixpkgs.nixlore.dev>
In-Reply-To: <478013@nixpkgs.nixlore.dev>
References: <478013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478013/commits/e6a92116be2335c03b0ed73ebdf8ff315be3b3d3
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/credo/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cr/credo/package.nix

diff --git a/pkgs/by-name/cr/credo/package.nix b/pkgs/by-name/cr/credo/package.nix
new file mode 100644
index 000000000000..7c363e8e7f35
--- /dev/null
+++ b/pkgs/by-name/cr/credo/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  beamPackages,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+beamPackages.mixRelease rec {
+  pname = "credo";
+  version = "1.7.15";
+
+  src = fetchFromGitHub {
+    owner = "rrrene";
+    repo = "credo";
+    rev = "v${version}";
+    hash = "sha256-xAMWqX7ehmge+U7628kz9IFLCsJzfJr5C/Qf0DUwqOE=";
+  };
+
+  escriptBinName = "credo";
+
+  stripDebug = true;
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    pname = "mix-deps-${pname}";
+    inherit src version;
+    inherit (beamPackages) elixir;
+    hash = "sha256-N7Rn9tmdTb9CAUWMNAyiQHz4quodHBy0sKu/dy1Thu8=";
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/rrrene/credo/";
+    description = "Static code analysis tool for the Elixir language with a focus on code consistency and teaching";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    mainProgram = "credo";
+    maintainers = with lib.maintainers; [ a-kenji ];
+  };
+}
