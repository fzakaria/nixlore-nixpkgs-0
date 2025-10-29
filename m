From: =?utf-8?b?4py/IGNvcmV5ICh0aGV5L3RoZW0p?= <c@rey.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] transmissionic: init at 1.8.0
Date: Wed, 29 Oct 2025 17:41:13 +0000
Message-ID: <456785.patch.f481d758df93@nixpkgs.nixlore.dev>
In-Reply-To: <456785@nixpkgs.nixlore.dev>
References: <456785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456785/commits/f481d758df932ff3d8ee47a0aa5f8ee913d411c4
X-GitHub-Login: stackptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmissionic/package.nix | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/tr/transmissionic/package.nix

diff --git a/pkgs/by-name/tr/transmissionic/package.nix b/pkgs/by-name/tr/transmissionic/package.nix
new file mode 100644
index 000000000000..067fe87a0460
--- /dev/null
+++ b/pkgs/by-name/tr/transmissionic/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage rec {
+  pname = "transmissionic";
+  version = "v1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "6c65726f79";
+    repo = "Transmissionic";
+    rev = version;
+    hash = "sha256-ROJljJuNqViNs2axQppxpbDByDL82yhbGIDDV9UQeZ8=";
+  };
+
+  npmDepsHash = "sha256-/Px6vthVCBw0vLhkeMNZ5VuZQWSr+iglYn4lUxKNEvE=";
+
+  npmBuildScript = "build:webui";
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+    touch $out/default.json
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Remote for Transmission Daemon";
+    homepage = "https://github.com/6c65726f79/Transmissionic";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      stackptr
+    ];
+    platforms = platforms.all;
+  };
+}
