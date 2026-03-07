From: "epic9491" <graham@gumbolabs.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] future-cursors: init at 0-unstable-2021-07-16
Date: Sat, 07 Mar 2026 20:46:46 +0000
Message-ID: <497690.patch.e6515bb745fb@nixpkgs.nixlore.dev>
In-Reply-To: <497690@nixpkgs.nixlore.dev>
References: <497690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497690/commits/e6515bb745fbdc09316a7e0c451084bce10a08ae
X-GitHub-Login: nuclear-gumbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/future-cursors/package.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/fu/future-cursors/package.nix

diff --git a/pkgs/by-name/fu/future-cursors/package.nix b/pkgs/by-name/fu/future-cursors/package.nix
new file mode 100644
index 000000000000..120b7f0415fe
--- /dev/null
+++ b/pkgs/by-name/fu/future-cursors/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "future-cursors";
+  version = "0-unstable-2021-07-16";
+
+  src = fetchFromGitHub {
+    owner = "yeyushengfan258";
+    repo = "Future-cursors";
+    rev = "587c14d2f5bd2dc34095a4efbb1a729eb72a1d36";
+    hash = "sha256-ziEgMasNVhfzqeURjYJK1l5BeIHk8GK6C4ONHQR7FyY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -dm 755 $out/share/icons/Future-cursors
+    cp -r dist/* $out/share/icons/Future-cursors/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Future cursor theme";
+    homepage = "https://github.com/yeyushengfan258/Future-cursors";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ epic9491 ];
+  };
+})
