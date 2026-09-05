From: "Jacka" <111729221+Jacka10086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mac80211-hwsim-mgmt: init at unstable-2020-03-11
Date: Sat, 05 Sep 2026 05:03:29 +0000
Message-ID: <560109.patch.8cefb8cb4d8a@nixpkgs.nixlore.dev>
In-Reply-To: <560109@nixpkgs.nixlore.dev>
References: <560109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560109/commits/8cefb8cb4d8aa5cf90303951b4687b708407acb6
X-GitHub-Login: Jacka10086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mac80211-hwsim-mgmt/package.nix        | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix

diff --git a/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix b/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix
new file mode 100644
index 000000000000..b64d85325dd7
--- /dev/null
+++ b/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libevent,
+  libnl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mac80211-hwsim-mgmt";
+  version = "unstable-2020-03-11";
+
+  # The upstream repository (patgrosse/mac80211_hwsim_mgmt) is unmaintained
+  # since 2017; Mininet-WiFi maintains this fork and vendors it in its
+  # installation script (util/install.sh).
+  src = fetchFromGitHub {
+    owner = "ramonfontes";
+    repo = "mac80211_hwsim_mgmt";
+    rev = "9d2cb2138bc41d1ee0227b4770aa8fc76f52fa13";
+    hash = "sha256-sbE7Oas24YKN7JJPSqVa7iizxAIMrCQsL30simVdy1E=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libevent
+    libnl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 hwsim_mgmt/hwsim_mgmt $out/bin/hwsim_mgmt
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Management tool for the mac80211_hwsim kernel module";
+    homepage = "https://github.com/ramonfontes/mac80211_hwsim_mgmt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jacka10086 ];
+    mainProgram = "hwsim_mgmt";
+    platforms = lib.platforms.linux;
+  };
+})
