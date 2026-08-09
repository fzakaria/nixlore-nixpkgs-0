From: "GearKite" <onyx-commute-quit@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tildefriends: init
Date: Sun, 09 Aug 2026 12:12:32 +0000
Message-ID: <550762.patch.62e25ac93145@nixpkgs.nixlore.dev>
In-Reply-To: <550762@nixpkgs.nixlore.dev>
References: <550762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550762/commits/62e25ac9314526f3eef5458dd6909c7d3df2f0ca
X-GitHub-Login: GearKite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tildefriends/package.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ti/tildefriends/package.nix

diff --git a/pkgs/by-name/ti/tildefriends/package.nix b/pkgs/by-name/ti/tildefriends/package.nix
new file mode 100644
index 000000000000..8a967f93db93
--- /dev/null
+++ b/pkgs/by-name/ti/tildefriends/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  openssl,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tildefriends";
+  version = "0.2026.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchgit {
+    url = "https://dev.tildefriends.net/cory/tildefriends.git";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VK1hSnhw1v8kX6zxt4zrknS2MA1Qphtf71CC1IL75EQ=";
+  };
+
+  nativeBuildInputs = [
+    which
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  buildFlags = [ "release" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D out/release/tildefriends $out/bin/tildefriends
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://tildefriends.net";
+    description = "A Secure Scuttlebutt decentralized social network client";
+    mainProgram = "tildefriends";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GearKite ];
+    platforms = lib.platforms.all;
+  };
+})
