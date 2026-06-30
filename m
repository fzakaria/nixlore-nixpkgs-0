From: "Wararat Choyrum" <real@iw2tryhard.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tlwg-arundina: init at 0.4.0
Date: Tue, 30 Jun 2026 02:44:12 +0000
Message-ID: <536873.patch.0b033ba1043a@nixpkgs.nixlore.dev>
In-Reply-To: <536873@nixpkgs.nixlore.dev>
References: <536873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536873/commits/0b033ba1043a653a08ba0931472c6e5d63240342
X-GitHub-Login: itscrystalline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Arundina font, provided by the Thai Linux Working Group.
---
 pkgs/by-name/tl/tlwg-arundina/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlwg-arundina/package.nix

diff --git a/pkgs/by-name/tl/tlwg-arundina/package.nix b/pkgs/by-name/tl/tlwg-arundina/package.nix
new file mode 100644
index 000000000000..9667c7333bd3
--- /dev/null
+++ b/pkgs/by-name/tl/tlwg-arundina/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  fontforge,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tlwg-arundina";
+  version = "0.4.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tlwg";
+    repo = "fonts-arundina";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-ZiLMqgl+kpf9bT9591f20hH+fB2H5po37Mn4jfWAIhM=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+  ];
+
+  buildInputs = [ fontforge ];
+
+  meta = {
+    description = "The Arundina font, provided by the Thai Linux Working Group.";
+    homepage = "https://github.com/tlwg/fonts-arundina";
+    license = with lib.licenses; [ bitstreamVera ];
+    maintainers = [ lib.maintainers.itscrystalline ];
+  };
+})
