From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] udp514-journal: init at 0.3.0
Date: Sat, 22 Aug 2026 20:22:08 +0000
Message-ID: <555498.patch.48ea9be97ef4@nixpkgs.nixlore.dev>
In-Reply-To: <555498@nixpkgs.nixlore.dev>
References: <555498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555498/commits/48ea9be97ef4130484a92111181f778bed238c02
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d347bbc0d24b6d12583edd189413e1641bf54d05)
---
 pkgs/by-name/ud/udp514-journal/package.nix | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ud/udp514-journal/package.nix

diff --git a/pkgs/by-name/ud/udp514-journal/package.nix b/pkgs/by-name/ud/udp514-journal/package.nix
new file mode 100644
index 000000000000..dde930b7e5ea
--- /dev/null
+++ b/pkgs/by-name/ud/udp514-journal/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  systemdLibs,
+  pkg-config,
+  discount
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "udp514-journal";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "eworm-de";
+    repo = "udp514-journal";
+    tag = finalAttrs.version;
+    hash = "sha256-ufxxeW2G6C/DEzVgVVrQjUsI4tDvaqi5VrXZIr2Eh7Y=";
+  };
+
+  buildInputs = [
+    systemdLibs
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    discount
+  ];
+
+  # brute-force patching - remove /usr/ from install paths
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail "$(DESTDIR)/usr/" "$(DESTDIR)/"
+  '';
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+  installTargets = [
+    "install-bin"
+    "install-doc"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = with lib; {
+    description = "Forward syslog from network (udp/514) to journal";
+    homepage = "https://github.com/eworm-de/udp514-journal";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ usovalx ];
+  };
+})
