From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weathr: init at 1.3.0
Date: Tue, 17 Feb 2026 06:24:31 +0000
Message-ID: <491303.patch.4c1e4f0ad6e3@nixpkgs.nixlore.dev>
In-Reply-To: <491303@nixpkgs.nixlore.dev>
References: <491303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491303/commits/4c1e4f0ad6e3962a716abac46d48c2ae43c93c4d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/we/weathr/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/we/weathr/package.nix

diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
new file mode 100644
index 000000000000..1bf5e1e923d6
--- /dev/null
+++ b/pkgs/by-name/we/weathr/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  pkg-config,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "weathr";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Veirt";
+    repo = "weathr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JwI5a+O5Nu39Nr0st5yBLTM5kPLC8UIGAoBMqxnOOl4=";
+  };
+
+  cargoHash = "sha256-Yj1WxpOLL8GiVpCebPZQgdw+L9g+4CNY7n2z8PJQz4k=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  checkFlags = [
+    # network dependent tests
+    "--skip=weather_client_integration_test"
+    "--skip=test_cache_invalidation"
+    "--skip=test_weather_client_integration_realistic_weather_ranges"
+    "--skip=test_weather_client_integration_cache_behavior"
+    "--skip=test_weather_client_integration_cache_invalidation"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Veirt/weathr/releases/tag/v${finalAttrs.version}";
+    description = "Terminal weather app with ASCII animations driven by real-time weather data";
+    homepage = "https://github.com/Veirt/weathr";
+    license = lib.licenses.mit;
+    mainProgram = "weathr";
+    maintainers = with lib.maintainers; [ phanirithvij ];
+  };
+})
