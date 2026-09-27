From: =?utf-8?q?=E5=B9=B3=E5=9F=8E=E4=B8=89=E9=83=8E?= <heizeisaburou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uxsm: init at 0.1.0
Date: Sun, 27 Sep 2026 20:54:34 +0000
Message-ID: <567642.patch.dec89d91d18e@nixpkgs.nixlore.dev>
In-Reply-To: <567642@nixpkgs.nixlore.dev>
References: <567642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567642/commits/dec89d91d18e9237813fd3324c7ac6175b5bff96
X-GitHub-Login: heizeisaburou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ux/uxsm/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ux/uxsm/package.nix

diff --git a/pkgs/by-name/ux/uxsm/package.nix b/pkgs/by-name/ux/uxsm/package.nix
new file mode 100644
index 000000000000..25e0298dc24f
--- /dev/null
+++ b/pkgs/by-name/ux/uxsm/package.nix
@@ -0,0 +1,56 @@
+# Nix does not call the project's Makefile: buildGoModule builds and installs
+# the binary itself, so everything else the Makefile installs ―the systemd user
+# units and the manual page― is installed in postInstall.
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "uxsm";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "heizeisaburou";
+    repo = "uxsm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SW+j06+kVSxv4hPiVToMm2w5NSeea9dhVGa9dDJn5jw=";
+  };
+
+  # Standard library only: no vendor directory to hash.
+  vendorHash = null;
+
+  subPackages = [ "cmd/uxsm" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # What the Makefile installs besides the binary.
+  postInstall = ''
+    for f in data/systemd/user/*.in; do
+      unit=$out/lib/systemd/user/$(basename "$f" .in)
+      install -Dm644 "$f" "$unit"
+      substituteInPlace "$unit" --replace-quiet @BINDIR@ $out/bin
+    done
+    for f in data/man/*.1.in; do
+      page=$out/share/man/man1/$(basename "$f" .in)
+      install -Dm644 "$f" "$page"
+      substituteInPlace "$page" \
+        --replace-quiet @BINDIR@ $out/bin \
+        --replace-quiet @VERSION@ "${finalAttrs.version}"
+    done
+  '';
+
+  meta = {
+    description = "X11 session manager for systemd --user, the X11 counterpart of uwsm";
+    homepage = "https://github.com/heizeisaburou/uxsm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ heizeisaburou ];
+    mainProgram = "uxsm";
+    platforms = lib.platforms.linux;
+  };
+})
