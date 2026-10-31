From: "killioiden" <derek.verduijn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fractal-renderer: init at 0.1.0
Date: Sat, 31 Oct 2026 02:04:33 +0000
Message-ID: <581226.patch.e218c699e38d@nixpkgs.nixlore.dev>
In-Reply-To: <581226@nixpkgs.nixlore.dev>
References: <581226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581226/commits/e218c699e38d2c40f4d08df833f02553e61d918e
X-GitHub-Login: Definitely-Not-A-Dolphin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 +++++
 pkgs/by-name/fr/fractal-renderer/package.nix | 27 ++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/fr/fractal-renderer/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index da5ee494c560..74d1093d7c3a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15318,6 +15318,12 @@
     githubId = 20063;
     name = "Pascal Hertleif";
   };
+  killioiden = {
+    email = "derek.verduijn@proton.me";
+    github = "Definitely-Not-A-Dolphin";
+    githubId = 158269354;
+    name = "Derek Verduijn";
+  };
   kilyanni = {
     name = "Nikolas Kilian";
     email = "nix@nkilian.org";
diff --git a/pkgs/by-name/fr/fractal-renderer/package.nix b/pkgs/by-name/fr/fractal-renderer/package.nix
new file mode 100644
index 000000000000..36c23ec5aa7b
--- /dev/null
+++ b/pkgs/by-name/fr/fractal-renderer/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fractal-renderer";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Definitely-Not-A-Dolphin";
+    repo = "Fractal-Renderer";
+    tag = finalAttrs.version;
+    hash = "sha256-ueTsR4KhvXkQK/v19HtEci4FEd1BCcxthFn6aJBmUck=";
+  };
+
+  cargoHash = "sha256-BNXHycv1iIOUPrGjv9HlPwJCaQncKnKegUiUoQ7MMcw=";
+
+  meta = {
+    description = "Render certain fractals in a terminal";
+    homepage = "https://github.com/Definitely-Not-A-Dolphin/Fractal-Renderer";
+    license = lib.licenses.mit;
+    mainProgram = "fractal-renderer";
+    maintainers = [ lib.maintainers.killioiden ];
+  };
+})
