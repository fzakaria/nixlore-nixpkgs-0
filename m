From: "starhazze" <starhazze@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] varlpenis: init at 3.0.4
Date: Fri, 12 Jun 2026 00:07:33 +0000
Message-ID: <530893.patch.6666a3c80c3e@nixpkgs.nixlore.dev>
In-Reply-To: <530893@nixpkgs.nixlore.dev>
References: <530893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530893/commits/6666a3c80c3e46e60b0ee936da315523ee777a58
X-GitHub-Login: heyarwie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-sonnet-4-6
---
 pkgs/by-name/va/varlpenis/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/va/varlpenis/package.nix

diff --git a/pkgs/by-name/va/varlpenis/package.nix b/pkgs/by-name/va/varlpenis/package.nix
new file mode 100644
index 000000000000..bb7e239ff034
--- /dev/null
+++ b/pkgs/by-name/va/varlpenis/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  fetchFromCodeberg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "varlpenis";
+  version = "3.0.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "ssterling";
+    repo = "varlpenis";
+    tag = "v${version}";
+    hash = "sha256-XfdflE+IsJSWgjafruVyC8KagQ+RC84A5PGYI6Fjni4=";
+  };
+
+  # fixes upstream typo in configure script ("$cd_pwd" instead of "$cs_pwd", causing the working directory check to fail)
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail 'cd "$cd_pwd"' 'cd "$cs_pwd"'
+  '';
+
+  # upstream defaults to BSD make options (ifndef_guards="yes")
+  configureFlags = [ "--no-ifndef-guards" ];
+
+  meta = {
+    description = "Generate an ASCII-art penis of arbitrary length";
+    homepage = "https://codeberg.org/ssterling/varlpenis";
+    license = lib.licenses.mit;
+    mainProgram = "varlpenis";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ starhaze ];
+  };
+}
