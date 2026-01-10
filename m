From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uutils-hostname: init at 0.0.1-unstable-2026-01-08
Date: Sat, 10 Jan 2026 23:38:40 +0000
Message-ID: <478872.patch.9d19724632d9@nixpkgs.nixlore.dev>
In-Reply-To: <478872@nixpkgs.nixlore.dev>
References: <478872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478872/commits/9d19724632d96fe35eed3e3e90f47e738f14a04a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-hostname/package.nix | 33 +++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-hostname/package.nix

diff --git a/pkgs/by-name/uu/uutils-hostname/package.nix b/pkgs/by-name/uu/uutils-hostname/package.nix
new file mode 100644
index 000000000000..f9de647f54b9
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-hostname/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-hostname";
+  version = "0.0.1-unstable-2026-01-08";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "hostname";
+    rev = "a5590e823e2cb488ad14f61dee92e04cb4dc2704";
+    hash = "sha256-nWRkqONxbSwhphULpM+m14H/DSPmM4XdLJ7q2D4kooo=";
+  };
+
+  cargoHash = "sha256-1H4h01IqLVZrXNjnI36lGgsmg8rxHDAn9sbuvUxqPEQ=";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Rust reimplementation of the hostname project";
+    homepage = "https://github.com/uutils/hostname";
+    license = lib.licenses.mit;
+    mainProgram = "hostname";
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.unix;
+  };
+})
