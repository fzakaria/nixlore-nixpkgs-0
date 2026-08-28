From: "rokuroo171" <mrakkakhairilazwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] raind: init at 0.2.0
Date: Fri, 28 Aug 2026 07:10:13 +0000
Message-ID: <557274.patch.43144ccd9331@nixpkgs.nixlore.dev>
In-Reply-To: <557274@nixpkgs.nixlore.dev>
References: <557274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557274/commits/43144ccd9331b2f8e9b3213948674acd99d27933
X-GitHub-Login: rokuroo171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raind/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ra/raind/package.nix

diff --git a/pkgs/by-name/ra/raind/package.nix b/pkgs/by-name/ra/raind/package.nix
new file mode 100644
index 000000000000..d25f37af0e7e
--- /dev/null
+++ b/pkgs/by-name/ra/raind/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "raind";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rokuroo171";
+    repo = "raind";
+    rev = "v${version}";
+    hash = "sha256-zH5RP1mCxLdyqcDLlMG8zwodsEsez2XePtiWO+m/ST4=";
+  };
+
+  vendorHash = "sha256-8UprJXRLFO3giWAm8k+vbNz7HPYwKW7cD36qc3hEkzE=";
+
+  meta = {
+    description = "Terminal weather screensaver with four modes: rain, thunder, snow, meteor";
+    homepage = "https://github.com/rokuroo171/raind";
+    license = lib.licenses.mit;
+    mainProgram = "raind";
+    maintainers = with lib.maintainers; [ rokuroo171 ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
