From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cfait: init at 1.2.0
Date: Sat, 17 Oct 2026 11:58:59 +0000
Message-ID: <575223.patch.ae85145a02c5@nixpkgs.nixlore.dev>
In-Reply-To: <575223@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223/commits/ae85145a02c5e1e9d7c2ed3a1deba4fd26d8902a
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfait/package.nix

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
new file mode 100644
index 000000000000..c69ead69f1ed
--- /dev/null
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  openssl,
+  cacert,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cfait";
+  version = "1.2.0";
+
+  src = fetchFromGitea {
+    domain = "git.disroot.org";
+    owner = "trougnouf";
+    repo = "cfait";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AB9bGo+C7ySM0EodoHLxpcxKPEK6ytFaiWgnXLi5FSg=";
+  };
+
+  cargoHash = "sha256-pSXujSOdK51LjT3MaVXR1V7FmrJs2o3O5y/mZmAXxag=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  meta = {
+    description = "Fast, offline-first CalDAV and local task manager";
+    homepage = "https://git.disroot.org/trougnouf/cfait";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ JorySeverijnse ];
+    mainProgram = "cfait";
+  };
+})
