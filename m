From: "zackmsa777-a11y" <zackmsa777-a11y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustftechh: init at 0.1.0
Date: Fri, 18 Sep 2026 12:55:49 +0000
Message-ID: <564581.patch.fd034a1c1705@nixpkgs.nixlore.dev>
In-Reply-To: <564581@nixpkgs.nixlore.dev>
References: <564581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564581/commits/fd034a1c17054c9b9d69157524d2a7705654bd58
X-GitHub-Login: zackmsa777-a11y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 ++++++
 pkgs/by-name/ru/rustftechh/package.nix | 30 ++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustftechh/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8495bc41199a..3a13f772ae2d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32334,6 +32334,12 @@
     githubId = 19353212;
     name = "Maxwell Anderson";
   };
+  zackmsa777-a11y = {
+    name = "zackmsa777-a11y";
+    email = "zackmsa777-a11y@users.noreply.github.com";
+    github = "zackmsa777-a11y";
+    githubId = 243164115;
+  };
   zagy = {
     email = "cz@flyingcircus.io";
     github = "zagy";
diff --git a/pkgs/by-name/ru/rustftechh/package.nix b/pkgs/by-name/ru/rustftechh/package.nix
new file mode 100644
index 000000000000..042c356fda4f
--- /dev/null
+++ b/pkgs/by-name/ru/rustftechh/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustftechh";
+  version = "0.1.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9gnfvRGw0FHnn8L2Q6vM6wMAYec6xcrR+MzcqI0ZAuw=";
+  };
+
+  cargoHash = "sha256-HI0RhTn0GvjVq/pof2ZICOnwJgtYr0SKac+i55M2ptc=";
+
+  meta = {
+    description = "Blazingly fast system information fetch tool written in Rust";
+    homepage = "https://github.com/zackmsa777-a11y/rustfetch";
+    changelog = "https://github.com/zackmsa777-a11y/rustfetch/blob/master/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "rustfetch";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ zackmsa777-a11y ];
+  };
+})
