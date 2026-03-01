From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] hareThirdParty.hare-xml: init at 0.25.2.0
Date: Sun, 01 Mar 2026 10:08:36 +0000
Message-ID: <495479.patch.1ae2c4a0a40c@nixpkgs.nixlore.dev>
In-Reply-To: <495479@nixpkgs.nixlore.dev>
References: <495479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495479/commits/1ae2c4a0a40c0389cfe26300a7583fb6b5e21726
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-third-party/hare-xml/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/hare-third-party.nix           |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/hare-third-party/hare-xml/default.nix

diff --git a/pkgs/development/hare-third-party/hare-xml/default.nix b/pkgs/development/hare-third-party/hare-xml/default.nix
new file mode 100644
index 000000000000..5078801f74d2
--- /dev/null
+++ b/pkgs/development/hare-third-party/hare-xml/default.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromSourcehut,
+  hareHook,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-xml";
+  version = "0.25.2.0";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hare-xml";
+    tag = finalAttrs.version;
+    hash = "sha256-YAXUt/gLtGgT/4XXwaVaFEkeWMTBxwjUeeHHm8o3QcA=";
+  };
+
+  nativeBuildInputs = [ hareHook ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://git.sr.ht/~sircmpwn/hare-xml/";
+    description = "This package provides XML support for Hare";
+    license = with lib.licenses; [ mpl20 ];
+    maintainers = with lib.maintainers; [ sikmir ];
+    inherit (hareHook.meta) platforms badPlatforms;
+  };
+})
diff --git a/pkgs/top-level/hare-third-party.nix b/pkgs/top-level/hare-third-party.nix
index f7bf47d58b01..6dc7bc50bc69 100644
--- a/pkgs/top-level/hare-third-party.nix
+++ b/pkgs/top-level/hare-third-party.nix
@@ -13,5 +13,6 @@ lib.makeScope newScope (
     hare-ssh = callPackage ../development/hare-third-party/hare-ssh { };
     hare-toml = callPackage ../development/hare-third-party/hare-toml { };
     hare-png = callPackage ../development/hare-third-party/hare-png { };
+    hare-xml = callPackage ../development/hare-third-party/hare-xml { };
   }
 )
