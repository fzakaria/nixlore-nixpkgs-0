From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uradvd: init at 0-unstable-2025-08-16
Date: Sat, 13 Sep 2025 12:01:51 +0000
Message-ID: <442604.patch.130ae62f938a@nixpkgs.nixlore.dev>
In-Reply-To: <442604@nixpkgs.nixlore.dev>
References: <442604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442604/commits/130ae62f938a8aeb7ff586086cf067f0cbac48ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ebca7541f5900abcb2b17d6a0e1b9cb0f8df512)
---
 pkgs/by-name/ur/uradvd/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ur/uradvd/package.nix

diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
new file mode 100644
index 000000000000..a1f22521d654
--- /dev/null
+++ b/pkgs/by-name/ur/uradvd/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "uradvd";
+  version = "0-unstable-2025-08-16";
+
+  src = fetchFromGitHub {
+    owner = "freifunk-gluon";
+    repo = "uradvd";
+    rev = "b37524dfb0292c425fd61f5bffb3101fb1979264";
+    hash = "sha256-PyOAt9dTFdHHF7OlHi9BBTjCN2Hmk8BsHkD2rV94ZDM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D --mode=0755 uradvd -t "$out/bin"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tiny IPv6 Router Advertisement Daemon";
+    homepage = "https://github.com/freifunk-gluon/uradvd";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aiyion ];
+    mainProgram = "uradvd";
+  };
+}
