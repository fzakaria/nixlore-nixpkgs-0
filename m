From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmdg: init at 1.05-unstable-2026-06-11
Date: Wed, 24 Jun 2026 13:58:10 +0000
Message-ID: <534958.patch.51557f9e30d2@nixpkgs.nixlore.dev>
In-Reply-To: <534958@nixpkgs.nixlore.dev>
References: <534958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534958/commits/51557f9e30d20f82348bc034bd088dcbe84ac8eb
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmdg/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmdg/package.nix

diff --git a/pkgs/by-name/cm/cmdg/package.nix b/pkgs/by-name/cm/cmdg/package.nix
new file mode 100644
index 000000000000..b078d33b5793
--- /dev/null
+++ b/pkgs/by-name/cm/cmdg/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  lynx,
+  gnupg,
+  less,
+  nano,
+  makeBinaryWrapper,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cmdg";
+  version = "1.05-unstable-2026-06-11";
+
+  src = fetchFromGitHub {
+    owner = "ThomasHabets";
+    repo = "cmdg";
+    rev = "069abc1f2c249ffef49cb3910e8f901639de7618";
+    hash = "sha256-wUC90UucAHkNvjvU2vEp35tpOAzNavLi8qJCgIG14Bc=";
+  };
+
+  vendorHash = "sha256-r6gjZOWcztX0N9BualwRFulxo/zlA3fvF1CNjIeSZd0=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  subPackages = [ "cmd/cmdg" ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/cmdg  \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          lynx
+          gnupg
+        ]
+      }"  \
+      --set-default PAGER "${lib.getExe less}"  \
+      --set-default EDITOR "${lib.getExe nano}"
+  '';
+
+  meta = {
+    description = "Command line Gmail client";
+    homepage = "https://github.com/ThomasHabets/cmdg";
+    mainProgram = "cmdg";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
