From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tamgamp-lv2: move to by-name
Date: Sat, 27 Sep 2025 08:59:12 +0000
Message-ID: <446584.patch.da3ee77ed4b8@nixpkgs.nixlore.dev>
In-Reply-To: <446584@nixpkgs.nixlore.dev>
References: <446584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446584/commits/da3ee77ed4b8d8cfbed2d35cf8a2a6952f7f16c3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/tamgamp.lv2/default.nix             | 63 -------------------
 pkgs/by-name/ta/tamgamp-lv2/package.nix       | 63 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 64 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/audio/tamgamp.lv2/default.nix
 create mode 100644 pkgs/by-name/ta/tamgamp-lv2/package.nix

diff --git a/pkgs/applications/audio/tamgamp.lv2/default.nix b/pkgs/applications/audio/tamgamp.lv2/default.nix
deleted file mode 100644
index 2f32a41460f4..000000000000
--- a/pkgs/applications/audio/tamgamp.lv2/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  lv2,
-  zita-resampler,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tamgamp.lv2";
-  version = "unstable-2020-06-14";
-
-  src = fetchFromGitHub {
-    owner = "sadko4u";
-    repo = "tamgamp.lv2";
-    rev = "426da74142fcb6b7687a35b2b1dda3392e171b92";
-    sha256 = "0dqsnim7v79rx13bkkh143gqz0xg26cpf6ya3mrwwprpf5hns2bp";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    lv2
-    zita-resampler
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/sadko4u/tamgamp.lv2";
-    description = "Guitar amplifier simulator";
-    longDescription = ''
-      Tamgamp (Pronouncement: "Damage Amp") is an LV2 guitar amp simulator that provides two plugins:
-
-       - Tamgamp - a plugin based on Guitarix DK Builder simulated chains.
-       - TamgampGX - a plugin based on tuned Guitarix internal amplifiers implementation.
-
-      The reference to the original Guitarix project: https://guitarix.org/
-
-      It simulates the set of the following guitar amplifiers:
-
-      - Fender Princeton Reverb-amp AA1164 (without reverb module)
-      - Fender Twin Reverb-Amp AA769 (Normal channel, bright off)
-      - Fender Twin Reverb-Amp AA769 (Vibrato channel, bright on)
-      - Marshall JCM-800 High-gain input
-      - Marshall JCM-800 Low-gain input
-      - Mesa/Boogie DC3 preamplifier (lead channel)
-      - Mesa/Boogie DC3 preamplifier (rhythm channel)
-      - Mesa Dual Rectifier preamplifier (orange channel, less gain)
-      - Mesa Dual Rectifier preamplifier (red channel, more gain)
-      - Peavey 5150II crunch channel
-      - Peavey 5150II lead channel
-      - VOX AC-30 Brilliant channel
-      - VOX AC-30 normal channel
-    '';
-    maintainers = [ maintainers.magnetophon ];
-    platforms = platforms.linux;
-    license = licenses.lgpl3Plus;
-  };
-}
diff --git a/pkgs/by-name/ta/tamgamp-lv2/package.nix b/pkgs/by-name/ta/tamgamp-lv2/package.nix
new file mode 100644
index 000000000000..2f32a41460f4
--- /dev/null
+++ b/pkgs/by-name/ta/tamgamp-lv2/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  lv2,
+  zita-resampler,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tamgamp.lv2";
+  version = "unstable-2020-06-14";
+
+  src = fetchFromGitHub {
+    owner = "sadko4u";
+    repo = "tamgamp.lv2";
+    rev = "426da74142fcb6b7687a35b2b1dda3392e171b92";
+    sha256 = "0dqsnim7v79rx13bkkh143gqz0xg26cpf6ya3mrwwprpf5hns2bp";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    lv2
+    zita-resampler
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/sadko4u/tamgamp.lv2";
+    description = "Guitar amplifier simulator";
+    longDescription = ''
+      Tamgamp (Pronouncement: "Damage Amp") is an LV2 guitar amp simulator that provides two plugins:
+
+       - Tamgamp - a plugin based on Guitarix DK Builder simulated chains.
+       - TamgampGX - a plugin based on tuned Guitarix internal amplifiers implementation.
+
+      The reference to the original Guitarix project: https://guitarix.org/
+
+      It simulates the set of the following guitar amplifiers:
+
+      - Fender Princeton Reverb-amp AA1164 (without reverb module)
+      - Fender Twin Reverb-Amp AA769 (Normal channel, bright off)
+      - Fender Twin Reverb-Amp AA769 (Vibrato channel, bright on)
+      - Marshall JCM-800 High-gain input
+      - Marshall JCM-800 Low-gain input
+      - Mesa/Boogie DC3 preamplifier (lead channel)
+      - Mesa/Boogie DC3 preamplifier (rhythm channel)
+      - Mesa Dual Rectifier preamplifier (orange channel, less gain)
+      - Mesa Dual Rectifier preamplifier (red channel, more gain)
+      - Peavey 5150II crunch channel
+      - Peavey 5150II lead channel
+      - VOX AC-30 Brilliant channel
+      - VOX AC-30 normal channel
+    '';
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.linux;
+    license = licenses.lgpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f8bdfab02049..6260bcb21304 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2430,6 +2430,7 @@ mapAliases {
   tabula = throw "tabula has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
   tailor = throw "'tailor' has been removed from nixpkgs, as it was unmaintained upstream."; # Added 2024-11-02
   tangogps = throw "'tangogps' has been renamed to/replaced by 'foxtrotgps'"; # Converted to throw 2024-10-17
+  tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
   taskwarrior = lib.warnOnInstantiate "taskwarrior was replaced by taskwarrior3, which requires manual transition from taskwarrior 2.6, read upstream's docs: https://taskwarrior.org/docs/upgrade-3/" taskwarrior2; # Added 2024-08-14
   taplo-cli = taplo; # Added 2022-07-30
   taplo-lsp = taplo; # Added 2022-07-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5e7bdaba66a..9b7491291b31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12958,8 +12958,6 @@ with pkgs;
 
   tagainijisho = libsForQt5.callPackage ../applications/office/tagainijisho { };
 
-  tamgamp.lv2 = callPackage ../applications/audio/tamgamp.lv2 { };
-
   telegram-desktop =
     kdePackages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop
       {
