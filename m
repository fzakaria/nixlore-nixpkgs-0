From: "Philipp Reiter" <p.reiter93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wireman: init at 0.6.0
Date: Sun, 06 Dec 2026 16:20:11 +0000
Message-ID: <598363.patch.ea64eb946257@nixpkgs.nixlore.dev>
In-Reply-To: <598363@nixpkgs.nixlore.dev>
References: <598363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598363/commits/ea64eb946257ce232dfee5d246633355be7e313f
X-GitHub-Login: preiter93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206162011.yUul4zo1BPLHFNxtqV11sC7goyLUk0zSZnNCpZkmmk4@z>

---
 pkgs/by-name/wi/wireman/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/wi/wireman/package.nix

diff --git a/pkgs/by-name/wi/wireman/package.nix b/pkgs/by-name/wi/wireman/package.nix
new file mode 100644
index 000000000000..467f55197f7c
--- /dev/null
+++ b/pkgs/by-name/wi/wireman/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wireman";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "preiter93";
+    repo = "wireman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mx1btjvCAI01W5OgKH1Ejspdw556dGEXPWnpTZZDu/0=";
+  };
+
+  cargoHash = "sha256-UMAK2mWHoqOyEQa3nS/rIMbR9UYn/ot/p78il1sW+Jw=";
+
+  cargoBuildFlags = [
+    "--package"
+    "wireman"
+  ];
+  cargoTestFlags = [ "--workspace" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI based gRPC client";
+    homepage = "https://github.com/preiter93/wireman";
+    changelog = "https://github.com/preiter93/wireman/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ preiter93 ];
+    mainProgram = "wireman";
+  };
+})
