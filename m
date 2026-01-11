From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmrfrs: init at 0.8.8
Date: Sun, 11 Jan 2026 07:55:33 +0000
Message-ID: <478952.patch.496652775643@nixpkgs.nixlore.dev>
In-Reply-To: <478952@nixpkgs.nixlore.dev>
References: <478952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478952/commits/49665277564335f8df4f34e3bc67e12401e18a88
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmrfrs/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/rm/rmrfrs/package.nix

diff --git a/pkgs/by-name/rm/rmrfrs/package.nix b/pkgs/by-name/rm/rmrfrs/package.nix
new file mode 100644
index 000000000000..d7e6b9ccfc10
--- /dev/null
+++ b/pkgs/by-name/rm/rmrfrs/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rmrfrs";
+  version = "0.8.8";
+
+  src = fetchFromGitHub {
+    owner = "trinhminhtriet";
+    repo = "rmrfrs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1QF1l6V6YmKDPqlbXpMeWg3Pt5AonBHelD63mJkSWNM=";
+  };
+
+  cargoHash = "sha256-mPQN/JN6b9/1xo1JSj0LpVjb7rGTwrfU0PY7pbENdg4=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Powerful filesystem cleaning tool designed to optimize storage by identifying and removing unnecessary files within known project structures";
+    homepage = "https://github.com/trinhminhtriet/rmrfrs";
+    downloadPage = "https://github.com/trinhminhtriet/rmrfrs";
+    changelog = "https://github.com/trinhminhtriet/rmrfrs/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      adda
+    ];
+    mainProgram = "rmrfrs";
+    platforms = with lib.platforms; windows ++ darwin ++ linux;
+  };
+})
