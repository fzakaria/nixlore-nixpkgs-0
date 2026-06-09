From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piu-piu: init at 1.2
Date: Tue, 09 Jun 2026 09:07:20 +0000
Message-ID: <529837.patch.627ad93595e8@nixpkgs.nixlore.dev>
In-Reply-To: <529837@nixpkgs.nixlore.dev>
References: <529837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529837/commits/627ad93595e816a4a5cf489589f4b6ca464c518d
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piu-piu/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pi/piu-piu/package.nix

diff --git a/pkgs/by-name/pi/piu-piu/package.nix b/pkgs/by-name/pi/piu-piu/package.nix
new file mode 100644
index 000000000000..168dc631ff09
--- /dev/null
+++ b/pkgs/by-name/pi/piu-piu/package.nix
@@ -0,0 +1,48 @@
+{
+  hostname,
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  netcat-gnu,
+  nix-update-script,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "piu-piu";
+  version = "1.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitHub {
+    owner = "vaniacer";
+    repo = "piu-piu-SH";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lwInRjaASHejyqwXuZLuKGj/vEbipgdHgVhQLX09nsc=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  # netcata and hostname are used for the multiplayer
+  installPhase = ''
+    install -m755 -D piu-piu "$out/bin/piu-piu"
+    wrapProgram "$out/bin/piu-piu" --prefix PATH : "${
+      lib.makeBinPath [
+        hostname
+        netcat-gnu
+      ]
+    }"
+  '';
+
+  meta = {
+    description = "Old School horizontal scroller 'Shoot Them All' game in bash";
+    homepage = "https://github.com/vaniacer/piu-piu-SH";
+    changelog = "https://github.com/vaniacer/piu-piu-SH/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasrivera ];
+    mainProgram = "piu-piu";
+    platforms = lib.platforms.all;
+  };
+})
