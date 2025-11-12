From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zzz: init at 0.2.0
Date: Wed, 12 Nov 2025 02:04:24 +0000
Message-ID: <460833.patch.26e836795048@nixpkgs.nixlore.dev>
In-Reply-To: <460833@nixpkgs.nixlore.dev>
References: <460833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460833/commits/26e8367950484dda0537b1855b5acbf2b600b7b6
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zz/zzz/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/zz/zzz/package.nix

diff --git a/pkgs/by-name/zz/zzz/package.nix b/pkgs/by-name/zz/zzz/package.nix
new file mode 100644
index 000000000000..38b7ce7b1391
--- /dev/null
+++ b/pkgs/by-name/zz/zzz/package.nix
@@ -0,0 +1,38 @@
+{
+  asciidoctor,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation rec {
+  pname = "zzz";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jirutka";
+    repo = "zzz";
+    tag = "v${version}";
+    hash = "sha256-gm/fzhgGM2kns051PKY223uesctvMj9LmLc4btUsTt8=";
+  };
+
+  postPatch = ''
+    substituteInPlace zzz.c --replace-fail \
+      'setenv("PATH", "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin", 1);' 'setenv("PATH", "/run/wrappers/bin:/run/current-system/sw/bin", 1);'
+  '';
+
+  nativeBuildInputs = [ asciidoctor ];
+
+  makeFlags = [
+    "prefix=$(out)"
+    "sysconfdir=$(out)/etc"
+  ];
+
+  meta = {
+    description = "Simple program to suspend or hibernate your computer";
+    mainProgram = "zzz";
+    homepage = "https://github.com/jirutka/zzz";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aanderse ];
+    platforms = lib.platforms.linux;
+  };
+}
