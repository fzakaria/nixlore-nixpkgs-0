From: "Dazor Plasma" <dazorplasma@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toptop: init at 0.1.3
Date: Fri, 21 Aug 2026 09:45:59 +0000
Message-ID: <555000.patch.f485b60707aa@nixpkgs.nixlore.dev>
In-Reply-To: <555000@nixpkgs.nixlore.dev>
References: <555000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555000/commits/f485b60707aacc7535197cf420dbd9a3a330f10f
X-GitHub-Login: DazorPlasma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.7 Flash)
---
 maintainers/maintainer-list.nix    |  7 +++++
 pkgs/by-name/to/toptop/package.nix | 41 ++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/to/toptop/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58100d013c3b..5a0aeb23d101 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6615,6 +6615,13 @@
     githubId = 47667941;
     name = "Daylin Morgan";
   };
+  dazor = {
+    email = "dazorplasma@proton.me";
+    github = "DazorPlasma";
+    githubId = 134785336;
+    name = "Dazor Plasma";
+    keys = [ { fingerprint = "AB41 757C A4E2 249C 2D20  F07C 4413 7CF1 DD8E 5336"; } ];
+  };
   dbalan = {
     email = "nix@dbalan.in";
     github = "dbalan";
diff --git a/pkgs/by-name/to/toptop/package.nix b/pkgs/by-name/to/toptop/package.nix
new file mode 100644
index 000000000000..5cc2c2f4517a
--- /dev/null
+++ b/pkgs/by-name/to/toptop/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  dust,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "toptop";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "DazorPlasma";
+    repo = "toptop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DZEw5o9+nGXMM2xepBOQ9SUTMjiknja9UwGbeIuFdKM=";
+  };
+
+  cargoHash = "sha256-bXQ6/jBUIv36SmV5c4Vj97LpL+kYi6oOpZL7KsGbngs=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/toptop \
+      --prefix PATH : ${lib.makeBinPath [ dust ]}
+  '';
+
+  meta = {
+    description = "A fast, lightweight, and modern terminal system monitor";
+    homepage = "https://github.com/DazorPlasma/toptop";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dazor ];
+    mainProgram = "toptop";
+    platforms = lib.platforms.linux;
+  };
+})
