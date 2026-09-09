From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyzig: init at 2026_03_26
Date: Wed, 09 Sep 2026 15:53:15 +0000
Message-ID: <561640.patch.4d0427a24276@nixpkgs.nixlore.dev>
In-Reply-To: <561640@nixpkgs.nixlore.dev>
References: <561640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561640/commits/4d0427a24276b04cd42b2ad3db512434a84cb935
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyzig/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/an/anyzig/package.nix

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
new file mode 100644
index 000000000000..8be841607ffe
--- /dev/null
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  zig_0_14,
+  nix-update-script,
+}:
+
+let
+  zig = zig_0_14;
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "anyzig";
+  version = "2026_03_26";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "marler8997";
+    repo = "anyzig";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MQWFKVXsJdv/kV9Kn0GexiSLNDJdd9IGN9rQa2lhF6k=";
+  };
+
+  postPatch = ''
+    substituteInPlace build.zig.zon --replace-fail \
+      '12201a08d7eff7619c8eb8284691a3ff959861b4bdd87216f180ed136672fb4ea26f' \
+      'zipcmdline-0.0.0-AAAAAKBaAAAaCNfv92GcjrgoRpGj_5WYYbS92HIW8YDt'
+  '';
+
+  nativeBuildInputs = [ zig ];
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-BeCa4IrFbb/bsz+ZuhKRUb9wV8a+JV/11FOBt8JJOKA=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Universal zig executable that lets you run any version of zig";
+    homepage = "https://github.com/marler8997/anyzig";
+    changelog = "https://github.com/marler8997/anyzig/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "zig";
+  };
+})
