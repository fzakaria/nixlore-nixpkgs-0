From: "Marta Sokolska" <marta@pionaiki.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pidgin-msn-pecan-crosstalk: init at 0.1.4-unstable-2025-08-11
Date: Wed, 01 Oct 2025 14:11:08 +0000
Message-ID: <447745.patch.1397e2e1c730@nixpkgs.nixlore.dev>
In-Reply-To: <447745@nixpkgs.nixlore.dev>
References: <447745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447745/commits/1397e2e1c730b3876cf6e55c85389c45991ddf3f
X-GitHub-Login: pionaiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin/pidgin-plugins/default.nix         |  2 ++
 .../pidgin-msn-pecan-crosstalk/default.nix    | 35 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-msn-pecan-crosstalk/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
index 5356d189112e..eb7b78f4c45f 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
@@ -38,6 +38,8 @@ lib.makeScope newScope (
 
     pidgin-window-merge = callPackage ./window-merge { };
 
+    pidgin-msn-pecan-crosstalk = callPackage ./pidgin-msn-pecan-crosstalk { };
+
     purple-discord = callPackage ./purple-discord { };
 
     purple-googlechat = callPackage ./purple-googlechat { };
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-msn-pecan-crosstalk/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-msn-pecan-crosstalk/default.nix
new file mode 100644
index 000000000000..c640b19ae44d
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-msn-pecan-crosstalk/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  pidgin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pidgin-msn-pecan-crosstalk";
+  version = "0.1.4-unstable-2025-08-11";
+  src = fetchgit {
+    url = "https://git.hiden.cc/CrossTalk/msn-pecan";
+    rev = "4d064f7665d41bee757a41f3d0c44a1ba2d3ce03";
+    hash = "sha256-Qh73CQVydS/sx5dHuH3onzjDFq/EwKlWbpsYGhKUkfs=";
+  };
+
+  meta = with lib; {
+    description = "A modified version of the pidgin-msn-pecan libpurple plugin, updated to connect to the CrossTalk service.";
+    license = licenses.gpl2Plus;
+    homepage = "https://git.hiden.cc/CrossTalk/msn-pecan";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ pionaiki ];
+  };
+
+  makeFlags = [
+    "PURPLE_LIBDIR=${placeholder "out"}/lib/purple-2"
+  ];
+
+  installPhase = ''
+    mkdir -p "$out/lib/purple-2"
+    install -D -m 755 "./libmsn-pecan.so" "$out/lib/purple-2/libmsn-pecan.so"
+  '';
+
+  buildInputs = [ pidgin ];
+}
