From: "jecaro" <jeancharles.quillet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podcast-dl: init at 12.1.8
Date: Sun, 09 Aug 2026 09:16:48 +0000
Message-ID: <550725.patch.658dbb797513@nixpkgs.nixlore.dev>
In-Reply-To: <550725@nixpkgs.nixlore.dev>
References: <550725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550725/commits/658dbb797513fbb309f67b00b738cb9e5ce10536
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podcast-dl/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/po/podcast-dl/package.nix

diff --git a/pkgs/by-name/po/podcast-dl/package.nix b/pkgs/by-name/po/podcast-dl/package.nix
new file mode 100644
index 000000000000..747b840512d2
--- /dev/null
+++ b/pkgs/by-name/po/podcast-dl/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "podcast-dl";
+  version = "12.1.8";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lightpohl";
+    repo = "podcast-dl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/TZuQG25N4v1tudQ7fGEua/uOz5clmbxscNzU5q3zhA=";
+  };
+
+  npmDepsHash = "sha256-qqs4mZPU5IufDwBnbD9Vhs7rHTg5ZYdRXHhWzvQBszE=";
+
+  dontNpmBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A CLI for downloading podcasts";
+    homepage = "https://github.com/lightpohl/podcast-dl";
+    changelog = "https://github.com/lightpohl/podcast-dl/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jecaro ];
+    mainProgram = "podcast-dl";
+    platforms = lib.platforms.all;
+  };
+})
