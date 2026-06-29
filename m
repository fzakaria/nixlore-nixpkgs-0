From: "Matteo Bonesoli" <snifex@phnxdev.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hare-update: init at 0.26.0.0
Date: Mon, 29 Jun 2026 13:51:37 +0000
Message-ID: <536666.patch.f2a8c12101c9@nixpkgs.nixlore.dev>
In-Reply-To: <536666@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666/commits/f2a8c12101c918d8946a62200435d706bf684153
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hare-update/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ha/hare-update/package.nix

diff --git a/pkgs/by-name/ha/hare-update/package.nix b/pkgs/by-name/ha/hare-update/package.nix
new file mode 100644
index 000000000000..a672389dd635
--- /dev/null
+++ b/pkgs/by-name/ha/hare-update/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromSourcehut,
+  hareHook,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-update";
+  version = "0.26.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hare-update";
+    tag = finalAttrs.version;
+    hash = "sha256-E6N9UMYdNTgy0tppBgOwT14WUXvjliSh/ps16fPDFN8=";
+  };
+
+  nativeBuildInputs = [
+    hareHook
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Tool for assisting in updating Hare codebases affected by breaking changes";
+    longDescription = ''
+      hare-update is a Hare add-on which assists in migrating a Hare codebases
+      to a newer release of Hare by scanning your code, identifying areas
+      impacted by breaking changes, and suggesting the appropriate fix.
+    '';
+    homepage = "https://git.sr.ht/~sircmpwn/hare-update";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ snifexx ];
+    # Same as the harec package except with added netbsd. harec also supports netbsd, so...
+    platforms =
+      with lib.platforms;
+      lib.intersectLists (netbsd ++ freebsd ++ openbsd ++ linux) (aarch64 ++ x86_64 ++ riscv64);
+    # Same as the harec package. The harec developers do not explicitly supprt
+    # MacOS, even if ports exists
+    badPlatforms = lib.platforms.darwin;
+  };
+})
