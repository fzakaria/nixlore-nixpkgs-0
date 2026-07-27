From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clin: init at 0.9.9
Date: Mon, 27 Jul 2026 19:51:32 +0000
Message-ID: <546410.patch.38a11eaedd49@nixpkgs.nixlore.dev>
In-Reply-To: <546410@nixpkgs.nixlore.dev>
References: <546410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546410/commits/38a11eaedd495f2139977698c35a5a8313c7b1a3
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clin/package.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/cl/clin/package.nix

diff --git a/pkgs/by-name/cl/clin/package.nix b/pkgs/by-name/cl/clin/package.nix
new file mode 100644
index 000000000000..7124eadf6169
--- /dev/null
+++ b/pkgs/by-name/cl/clin/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  zlib,
+  libgit2,
+  libx11,
+  libxcb,
+  installShellFiles,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "clin";
+  version = "0.9.9";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "reekta92";
+    repo = "clin-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1WrhXeKvxnBcBP8WJHKxLrgQ/FtsLrlBmhuU8McYbmg=";
+  };
+
+  cargoHash = "sha256-Lm5B6rjZy9mgCME+iFQlR62dqpP93+3Ds69LEFirouE=";
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+  buildInputs = [
+    openssl
+    zlib
+    libgit2
+    libx11
+    libxcb
+  ];
+
+  postInstall = "install -Dm444 assets/clin.desktop -t $out/share/applications";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Feature-packed TUI note management app inspired by Obsidian";
+    longDescription = ''
+      clin is a free, open-source terminal note manager inspired by Obsidian.
+      It packs Obsidian's core features — markdown editing and rendering, .canvas
+      files, and a force-directed graph view — into a roughly 2-5 MB Rust binary with
+      minimal resource use, while keeping the UI approachable.
+    '';
+    homepage = "https://github.com/reekta92/clin-rs/tree/main";
+    license = lib.licenses.gpl3;
+    mainProgram = "clin";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+})
