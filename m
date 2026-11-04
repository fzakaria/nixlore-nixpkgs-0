From: "backspace-phill" <mail@backspace-phill.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spork: init at 1.3.0
Date: Wed, 04 Nov 2026 17:02:06 +0000
Message-ID: <583235.patch.fb3f8d95c812@nixpkgs.nixlore.dev>
In-Reply-To: <583235@nixpkgs.nixlore.dev>
References: <583235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583235/commits/fb3f8d95c8123cc92ba28375e235341bc665868f
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spork/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sp/spork/package.nix

diff --git a/pkgs/by-name/sp/spork/package.nix b/pkgs/by-name/sp/spork/package.nix
new file mode 100644
index 000000000000..187d0d1f4e48
--- /dev/null
+++ b/pkgs/by-name/sp/spork/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  janet,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spork";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "janet-lang";
+    repo = "spork";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-H6QdzMXesedPmyGzq83H9rDxyw61Efv8BOPP+2rmulg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+
+  buildInputs = [ janet ];
+
+  dontBuild = true;
+
+  installPhase = ''
+
+    mkdir -p $out
+
+    export JANET_PATH=$out
+
+    janet --install .
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/janet-pm --help
+    $out/bin/janet-format --help
+    $out/bin/janet-netrepl --help
+  '';
+
+  meta = janet.meta // {
+    description = "Janet Project Manager for the Janet programming language";
+    mainProgram = "janet-pm";
+    programs = [
+      "janet-pm"
+      "janet-format"
+      "janet-netrepl"
+    ];
+  };
+})
