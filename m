From: "jamesarch" <james@archlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] createrepo-rs: init at 0.1.8
Date: Wed, 27 May 2026 09:43:53 +0000
Message-ID: <524765.patch.a47a0bc7d6bc@nixpkgs.nixlore.dev>
In-Reply-To: <524765@nixpkgs.nixlore.dev>
References: <524765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524765/commits/a47a0bc7d6bc64db3b3cf5c99062b514131c32ba
X-GitHub-Login: jamesarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/createrepo-rs/package.nix | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/cr/createrepo-rs/package.nix

diff --git a/pkgs/by-name/cr/createrepo-rs/package.nix b/pkgs/by-name/cr/createrepo-rs/package.nix
new file mode 100644
index 000000000000..8f31cca59bf1
--- /dev/null
+++ b/pkgs/by-name/cr/createrepo-rs/package.nix
@@ -0,0 +1,25 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "createrepo-rs";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "jamesarch";
+    repo = "createrepo_rs";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-skeASya0ARGM6vcO5OVvKD20SGYSCws1RSnbnJDYIdI=";
+  };
+
+  cargoHash = "sha256-70KuriwRVWSRKpGMYF5kY0e1PA4lL7YSU5j8p7ojdgA=";
+
+  meta = {
+    description = "Pure Rust RPM repository metadata generator — dnf/yum-compatible, zero FFI";
+    homepage = "https://github.com/jamesarch/createrepo_rs";
+    changelog = "https://github.com/jamesarch/createrepo_rs/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "createrepo_rs";
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
