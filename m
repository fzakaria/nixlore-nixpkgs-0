From: "jamesarch" <han.shan@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] createrepo-rs: init at 0.1.9
Date: Mon, 15 Jun 2026 11:15:24 +0000
Message-ID: <531948.patch.c3a4593f546c@nixpkgs.nixlore.dev>
In-Reply-To: <531948@nixpkgs.nixlore.dev>
References: <531948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531948/commits/c3a4593f546cd40118eb3bd2c35fec3263c109f8
X-GitHub-Login: jamesarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 +++++
 pkgs/by-name/cr/createrepo-rs/package.nix | 31 +++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/cr/createrepo-rs/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23cf0097e5d6..49c28d481999 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12144,6 +12144,12 @@
     github = "james-atkins";
     githubId = 9221409;
   };
+  jamesarch = {
+    email = "han.shan@live.cn";
+    github = "jamesarch";
+    githubId = 2214753;
+    name = "jamesarch";
+  };
   jamespeapen = {
     name = "James Eapen";
     email = "james.eapen@vai.org";
diff --git a/pkgs/by-name/cr/createrepo-rs/package.nix b/pkgs/by-name/cr/createrepo-rs/package.nix
new file mode 100644
index 000000000000..bd083a169309
--- /dev/null
+++ b/pkgs/by-name/cr/createrepo-rs/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "createrepo-rs";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "jamesarch";
+    repo = "createrepo_rs";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4y29y0xvmOngkTt2P6+UZxxH1SQ2taAT4TSbuALkj34=";
+  };
+
+  cargoHash = "sha256-70KuriwRVWSRKpGMYF5kY0e1PA4lL7YSU5j8p7ojdgA=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Pure Rust RPM repository metadata generator — dnf/yum-compatible, zero FFI";
+    homepage = "https://github.com/jamesarch/createrepo_rs";
+    changelog = "https://github.com/jamesarch/createrepo_rs/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "createrepo_rs";
+    maintainers = with lib.maintainers; [ jamesarch ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
