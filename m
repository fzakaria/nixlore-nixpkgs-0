From: "shichirouji21" <shichirouji21@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] himitsu-bako: init at 1.1.0
Date: Fri, 29 May 2026 13:58:08 +0000
Message-ID: <525584.patch.e042b95b1c19@nixpkgs.nixlore.dev>
In-Reply-To: <525584@nixpkgs.nixlore.dev>
References: <525584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525584/commits/e042b95b1c196e4b403e837663b4e839c42dde8f
X-GitHub-Login: shichirouji21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/himitsu-bako/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/hi/himitsu-bako/package.nix

diff --git a/pkgs/by-name/hi/himitsu-bako/package.nix b/pkgs/by-name/hi/himitsu-bako/package.nix
new file mode 100644
index 000000000000..b05deeb2efe4
--- /dev/null
+++ b/pkgs/by-name/hi/himitsu-bako/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fzf,
+  makeWrapper,
+  stdenv,
+  wl-clipboard,
+  xclip,
+  xsel,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "himitsu-bako";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "shichirouji21";
+    repo = "himitsu-bako";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8wQ0n3Xy5nnouDGMUfeM5eCiz+nthKzHvYa/Z+L43Go=";
+  };
+
+  vendorHash = "sha256-jwQvAIS8XCWjZtP9pKt1RRSaKBZ9dgDc2SD6q0K+sEs=";
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/himitsu-bako \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [ fzf ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [
+            wl-clipboard
+            xclip
+            xsel
+          ]
+        )
+      }
+  '';
+
+  meta = {
+    description = "Encrypted clipboard-backed secret storage using age";
+    homepage = "https://github.com/shichirouji21/himitsu-bako";
+    changelog = "https://github.com/shichirouji21/himitsu-bako/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ shichirouji21 ];
+    mainProgram = "himitsu-bako";
+    platforms = lib.platforms.unix;
+  };
+})
