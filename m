From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frezze: init at 0.1.3
Date: Fri, 10 Oct 2025 00:14:54 +0000
Message-ID: <450501.patch.94f4e56464f3@nixpkgs.nixlore.dev>
In-Reply-To: <450501@nixpkgs.nixlore.dev>
References: <450501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450501/commits/94f4e56464f3ccee2e472fa47da90f662b124b9c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frezze/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/fr/frezze/package.nix

diff --git a/pkgs/by-name/fr/frezze/package.nix b/pkgs/by-name/fr/frezze/package.nix
new file mode 100644
index 000000000000..4675b8568b27
--- /dev/null
+++ b/pkgs/by-name/fr/frezze/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "frezze";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "AbelHristodor";
+    repo = "frezze";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zjZOqw7LEgdN4knjDDDFghi81ZJhgFn06OZrUSrKtSg=";
+  };
+
+  cargoHash = "sha256-9oC14u/WTHUw3VGXsdZQDYN3jAR0Y+zig0ZRci+dl70=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  # Ship the SQL migrations that frezze applies at startup
+  postInstall = ''
+    mkdir -p $out/share/frezze
+    cp -r migrations $out/share/frezze/
+    wrapProgram $out/bin/frezze \
+      --set-default MIGRATIONS_PATH $out/share/frezze/migrations
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Block developers from merging anything on GitHub";
+    homepage = "https://github.com/AbelHristodor/frezze";
+    changelog = "https://github.com/AbelHristodor/frezze/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "frezze";
+  };
+})
