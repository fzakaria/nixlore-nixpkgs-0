From: "qam1s" <qam1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] niri-punto: init at 0.3.9
Date: Tue, 13 Oct 2026 14:35:51 +0000
Message-ID: <573614.patch.40114a03dcb4@nixpkgs.nixlore.dev>
In-Reply-To: <573614@nixpkgs.nixlore.dev>
References: <573614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573614/commits/40114a03dcb4dd658269d5e7a4fe30f06ad87f20
X-GitHub-Login: qam1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri-punto/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ni/niri-punto/package.nix

diff --git a/pkgs/by-name/ni/niri-punto/package.nix b/pkgs/by-name/ni/niri-punto/package.nix
new file mode 100644
index 000000000000..03a81fa3d588
--- /dev/null
+++ b/pkgs/by-name/ni/niri-punto/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "niri-punto";
+  version = "0.3.9";
+
+  src = fetchFromGitHub {
+    owner = "qam1s";
+    repo = "niri-punto";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-twPWIjaM/NfkaLzucUWe/gQ+hzpW53MPtGs7+7Vtz0k=";
+  };
+
+  cargoHash = "sha256-Wqnv0fgMcixsKVuZlnHnwAN0lFD8FCaqgFndNW8RERQ=";
+
+  postInstall = ''
+    install -Dm644 contrib/70-niri-punto.rules $out/lib/udev/rules.d/70-niri-punto.rules
+    install -Dm644 contrib/niri-punto.service $out/lib/systemd/user/niri-punto.service
+    substituteInPlace $out/lib/systemd/user/niri-punto.service \
+      --replace-fail "@@NIRI_PUNTO_EXE@@" "$out/bin/niri-punto"
+  '';
+
+  meta = with lib; {
+    description = "Keyboard layout corrector for the niri Wayland compositor";
+    homepage = "https://github.com/qam1s/niri-punto";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+    mainProgram = "niri-punto";
+    platforms = platforms.linux;
+  };
+})
