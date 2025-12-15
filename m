From: "Aspen Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.timegap: init
Date: Mon, 15 Dec 2025 00:08:29 +0000
Message-ID: <470880.patch.64349502d06c@nixpkgs.nixlore.dev>
In-Reply-To: <470880@nixpkgs.nixlore.dev>
References: <470880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470880/commits/64349502d06cf53af10e93821c072f9b602754f3
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timegap/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ti/timegap/package.nix

diff --git a/pkgs/by-name/ti/timegap/package.nix b/pkgs/by-name/ti/timegap/package.nix
new file mode 100644
index 000000000000..bf2ea4bcc09a
--- /dev/null
+++ b/pkgs/by-name/ti/timegap/package.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchurl, meson, ninja }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "timegap";
+  version = "8a822d4c21";
+
+  src = fetchurl {
+    url =
+      "https://codeberg.org/sphi/timegap/archive/${finalAttrs.version}.tar.gz";
+    hash = "sha256-aDLuxDWx5MIRJ7qIaJ5y4MYpToniy3xIvlISJtmBxUM=";
+  };
+
+  nativeBuildInputs = [ meson ninja ];
+
+  meta = {
+    description = ''
+      A tool to add timestamps to output lines of an arbitrary program and/or
+      display the duration of gaps between output lines.'';
+    license = lib.licenses.mit;
+    homepage = "https://codeberg.org/sphi/timegap";
+    mainProgram = "tg";
+    maintainers = with lib.maintainers; [ glittershark ];
+  };
+})
