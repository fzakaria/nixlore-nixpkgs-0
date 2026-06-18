From: "Josep Mengual" <josep@truita.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zine-ssg: init at 0.14.1
Date: Thu, 18 Jun 2026 21:55:45 +0000
Message-ID: <533116.patch.afa03a8deebb@nixpkgs.nixlore.dev>
In-Reply-To: <533116@nixpkgs.nixlore.dev>
References: <533116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533116/commits/afa03a8deebbd40e38b38dbc3a138a050290da9a
X-GitHub-Login: truita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zine-ssg/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/zi/zine-ssg/package.nix

diff --git a/pkgs/by-name/zi/zine-ssg/package.nix b/pkgs/by-name/zi/zine-ssg/package.nix
new file mode 100644
index 000000000000..1fa1781fa687
--- /dev/null
+++ b/pkgs/by-name/zi/zine-ssg/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  zig_0_17,
+  nix-update-script,
+}:
+
+let
+  zig = zig_0_17;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zine-ssg";
+  version = "0.14.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kristoff-it";
+    repo = "zine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nROe+jkm7t76iu9nXE5//ZAGHMStGxili7yvFE48emw=";
+  };
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-UWTsCHXq/Fes7uPI+VK81eH0lkwcE0a9UQ1mBceaTZM=";
+  };
+
+  nativeBuildInputs = [
+    zig
+  ];
+
+  zigBuildFlags = [ "-Dversion=${finalAttrs.version}" ];
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, Scalable, Flexible Static Site Generator (SSG)";
+    homepage = "https://zine-ssg.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ truita ];
+    mainProgram = "zine";
+    inherit (zig.meta) platforms;
+  };
+})
