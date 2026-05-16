From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zztgo: init at 0-unstable-2020-05-29
Date: Sat, 16 May 2026 07:25:13 +0000
Message-ID: <520737.patch.b95f99b7511e@nixpkgs.nixlore.dev>
In-Reply-To: <520737@nixpkgs.nixlore.dev>
References: <520737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520737/commits/b95f99b7511e9db52d2d540b3765a2ad7c789a17
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zz/zztgo/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/zz/zztgo/package.nix

diff --git a/pkgs/by-name/zz/zztgo/package.nix b/pkgs/by-name/zz/zztgo/package.nix
new file mode 100644
index 000000000000..98afbef2a7a8
--- /dev/null
+++ b/pkgs/by-name/zz/zztgo/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  makeWrapper,
+}:
+
+buildGoModule {
+  pname = "zztgo";
+  version = "0-unstable-2020-05-29";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "benhoyt";
+    repo = "zztgo";
+    rev = "9edb1452d887852c5c68cae0a91a6227cd4ef7a9";
+    hash = "sha256-Wz9xAcsT27scuR78X6+17l0RExpmh0uTQUOcQ9lHIkI=";
+  };
+
+  vendorHash = "sha256-0hOXo7Ww34yI5yrz4CDMuFZjPj9CqtmWxQoc9aEBFOs=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    install -Dm644 TOWN.ZZT $out/share/zztgo/TOWN.ZZT
+    install -Dm644 zzt.terminal $out/share/zztgo/zzt.terminal
+
+    wrapProgram $out/bin/zztgo \
+      --chdir $out/share/zztgo
+  '';
+
+  meta = {
+    description = "Port of ZZT to Go";
+    homepage = "https://github.com/benhoyt/zztgo";
+    mainProgram = "zztgo";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+}
