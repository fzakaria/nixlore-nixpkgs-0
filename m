From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neatmail: init at 05-unstable-2026-06-26
Date: Tue, 30 Jun 2026 14:35:44 +0000
Message-ID: <537082.patch.091422f9868f@nixpkgs.nixlore.dev>
In-Reply-To: <537082@nixpkgs.nixlore.dev>
References: <537082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537082/commits/091422f9868f94e39342b11ae9877f36833bb601
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neatmail/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ne/neatmail/package.nix

diff --git a/pkgs/by-name/ne/neatmail/package.nix b/pkgs/by-name/ne/neatmail/package.nix
new file mode 100644
index 000000000000..7710f62aff6d
--- /dev/null
+++ b/pkgs/by-name/ne/neatmail/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neatmail";
+  version = "05-unstable-2026-06-26";
+
+  src = fetchFromGitHub {
+    owner = "aligrudi";
+    repo = "neatmail";
+    rev = "5eac6d2640cd7777bb449fec46b242f2116b556b";
+    hash = "sha256-cVQNzDOT6xngzx+M6/GKjdJIg36QqnyolactxtQ3swo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 mail $out/bin/neatmail
+    install -Dm644 README $out/share/doc/neatmail/README
+
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "A text-mode email client";
+    homepage = "https://github.com/aligrudi/neatmail";
+    mainProgram = "neatmail";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
