From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-news: init at 0.3.0
Date: Tue, 20 Jan 2026 22:08:54 +0000
Message-ID: <482092.patch.4318331c6311@nixpkgs.nixlore.dev>
In-Reply-To: <482092@nixpkgs.nixlore.dev>
References: <482092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482092/commits/4318331c6311a1d9aca87bbce7caf8fa8e17e39d
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-news/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-news/package.nix

diff --git a/pkgs/by-name/gh/gh-news/package.nix b/pkgs/by-name/gh/gh-news/package.nix
new file mode 100644
index 000000000000..f70ba44eae8e
--- /dev/null
+++ b/pkgs/by-name/gh/gh-news/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  darwin,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gh-news";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "chmouel";
+    repo = "gh-news";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yWjo2YqlcXGWMO3srxbC+gZ9RCGy5r/Bp2tj3gvYyI0=";
+  };
+
+  cargoHash = "sha256-Xh82YyCmkWQoSZzuLCeqcr306KWWoplsvr76HzKHRzc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GitHub CLI extension to read your GitHub notifications in the terminal";
+    homepage = "https://github.com/chmouel/gh-news";
+    changelog = "https://github.com/chmouel/gh-news/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      vdemeester
+      chmouel
+    ];
+    mainProgram = "gh-news";
+  };
+})
