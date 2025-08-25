From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phanpy: init at 2025.07.18.3f4b1a6
Date: Mon, 25 Aug 2025 17:13:49 +0000
Message-ID: <436823.patch.58d27c70f32e@nixpkgs.nixlore.dev>
In-Reply-To: <436823@nixpkgs.nixlore.dev>
References: <436823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436823/commits/58d27c70f32e3a70196a1fc8a935fbade4fa5161
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phanpy/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ph/phanpy/package.nix

diff --git a/pkgs/by-name/ph/phanpy/package.nix b/pkgs/by-name/ph/phanpy/package.nix
new file mode 100644
index 000000000000..de7292a2bed0
--- /dev/null
+++ b/pkgs/by-name/ph/phanpy/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  config,
+  writeText,
+  conf ? config.phanpy.conf or null,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "phanpy";
+  version = "2025.07.18.3f4b1a6";
+
+  src = fetchFromGitHub {
+    owner = "cheeaun";
+    repo = "phanpy";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-0OkH/XojM0W2oun797sNJqFrxNqFau1P+NECxCrib20=";
+  };
+
+  npmDepsHash = "sha256-2a+5G0ENpjOvw+TuxEJrkabAB3uoQnaBQc7Nek7a/dw=";
+
+  preBuild = lib.optionalString (conf != null) ''
+    ${writeText ".env" conf}
+  '';
+
+  installPhase = ''
+    cp -ar dist $out
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimalistic opinionated Mastodon web client";
+    homepage = "https://phanpy.social/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      dvn0
+    ];
+    mainProgram = "phanpy";
+  };
+})
