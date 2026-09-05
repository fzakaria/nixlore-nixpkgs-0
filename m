From: "Jacka" <111729221+Jacka10086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mac80211-hwsim-mgmt: init at unstable-2017-02-28
Date: Sat, 05 Sep 2026 02:43:29 +0000
Message-ID: <560091.patch.239df949aa22@nixpkgs.nixlore.dev>
In-Reply-To: <560091@nixpkgs.nixlore.dev>
References: <560091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560091/commits/239df949aa2238474e0c52f408681a007c11f1b5
X-GitHub-Login: Jacka10086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mac80211-hwsim-mgmt/package.nix        | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix

diff --git a/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix b/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix
new file mode 100644
index 000000000000..6b3b5dbfb012
--- /dev/null
+++ b/pkgs/by-name/ma/mac80211-hwsim-mgmt/package.nix
@@ -0,0 +1,42 @@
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
+  version = "unstable-2017-02-28";
+
+  src = fetchFromGitHub {
+    owner = "patgrosse";
+    repo = "mac80211_hwsim_mgmt";
+    rev = "d6a7e3bf683731805c761dbd56af11fb6d6c7e76";
+    hash = "sha256-kVt+NtOKgep3Tnq4llkExM08Q09Nq90XEu06IOrrBMI=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libevent
+    libnl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 hwsim_mgmt/hwsim_mgmt $out/bin/hwsim_mgmt
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Management tool for the mac80211_hwsim kernel module";
+    homepage = "https://github.com/patgrosse/mac80211_hwsim_mgmt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jacka10086 ];
+    mainProgram = "hwsim_mgmt";
+    platforms = lib.platforms.linux;
+  };
+})
