From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] komikazoom: init at 0-unstable-2000-09-29
Date: Wed, 05 Nov 2025 04:24:33 +0000
Message-ID: <458716.patch.f28029940a86@nixpkgs.nixlore.dev>
In-Reply-To: <458716@nixpkgs.nixlore.dev>
References: <458716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458716/commits/f28029940a86127f65002547b7433adb14ef90dc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikazoom/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ko/komikazoom/package.nix

diff --git a/pkgs/by-name/ko/komikazoom/package.nix b/pkgs/by-name/ko/komikazoom/package.nix
new file mode 100644
index 000000000000..5bc73917c794
--- /dev/null
+++ b/pkgs/by-name/ko/komikazoom/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "komikazoom";
+  version = "0-unstable-2000-09-29";
+
+  src = fetchzip {
+    url = "https://www.1001fonts.com/download/komikazoom.zip";
+    hash = "sha256-/o2QPPPiQBkNU0XRxJyI0+5CKFEv4FKU3A5ku1zyVX4=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 *.ttf -t $out/share/fonts/ttf
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://pedroreina.net/apostrophiclab/0046-Komikazoom/komikazoom.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = lib.platforms.all;
+  };
+}
