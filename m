From: "Luna" <luna@girlsmell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meowhttp: init at 1.0
Date: Fri, 10 Oct 2025 19:15:52 +0000
Message-ID: <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
In-Reply-To: <450762@nixpkgs.nixlore.dev>
References: <450762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450762/commits/28400df3e93433512557516951587d4b0a14b0ca
X-GitHub-Login: maukkis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meowhttp/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/me/meowhttp/package.nix

diff --git a/pkgs/by-name/me/meowhttp/package.nix b/pkgs/by-name/me/meowhttp/package.nix
new file mode 100644
index 000000000000..8a350c4e0056
--- /dev/null
+++ b/pkgs/by-name/me/meowhttp/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  cmake,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "meowhttp";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "maukkis";
+    repo = "meowHttp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/V9k84Cew9IT63DeuOVG/4KxErbQz3x/6579QZ/eU60=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "C++ library to send https and wss requests";
+    homepage = "https://github.com/maukkis/meowHttp";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ maukkis ];
+    license = lib.licenses.asl20;
+  };
+})
