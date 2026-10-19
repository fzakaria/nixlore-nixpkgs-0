From: "Filip Kania" <hello@fkrq.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] limboole: init at 1.2
Date: Mon, 19 Oct 2026 14:00:59 +0000
Message-ID: <576007.patch.74d8b00a1644@nixpkgs.nixlore.dev>
In-Reply-To: <576007@nixpkgs.nixlore.dev>
References: <576007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576007/commits/74d8b00a16447f2abb76345ab6dbae70b822225c
X-GitHub-Login: filipkania
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limboole/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/li/limboole/package.nix

diff --git a/pkgs/by-name/li/limboole/package.nix b/pkgs/by-name/li/limboole/package.nix
new file mode 100644
index 000000000000..2cb8409e8125
--- /dev/null
+++ b/pkgs/by-name/li/limboole/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  picosat,
+  lingeling,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "limboole";
+  version = "1.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://fmv.jku.at/limboole/limboole${finalAttrs.version}.tgz";
+    hash = "sha256-/H7G21CI2ihGk35HJmjSg/ukbKjoQKr28T6hFhljfLY=";
+  };
+
+  buildInputs = [
+    picosat
+    lingeling
+  ];
+
+  postPatch = ''
+    tail -n +6 makefile.in > makefile
+  '';
+
+  dontConfigure = true;
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-O3 -DNDEBUG -DVERSION=${finalAttrs.version} -DLIMBOOLE_USE_LINGELING -I${lingeling}/include -DLIMBOOLE_USE_PICOSAT -I${picosat}/include/picosat -Wall";
+    NIX_LDFLAGS = "-llgl -lm -lpicosat";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 limboole $out/bin/limboole
+    install -Dm755 dimacs2boole $out/bin/dimacs2boole
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Satisfiability and validity checker for boolean formulas";
+    homepage = "https://fmv.jku.at/limboole/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fkania2
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
