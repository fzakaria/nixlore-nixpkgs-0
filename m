From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] debian-archive-keyring: init at 2025.1
Date: Thu, 13 Aug 2026 19:45:07 +0000
Message-ID: <552392.patch.ef4158268a8b@nixpkgs.nixlore.dev>
In-Reply-To: <552392@nixpkgs.nixlore.dev>
References: <552392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552392/commits/ef4158268a8bd847235360cd00375a3389168b07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b0117961db2b0df48172d71a1bcc61fe91b6bee)
---
 .../de/debian-archive-keyring/package.nix     | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/de/debian-archive-keyring/package.nix

diff --git a/pkgs/by-name/de/debian-archive-keyring/package.nix b/pkgs/by-name/de/debian-archive-keyring/package.nix
new file mode 100644
index 000000000000..6aacf70c37c6
--- /dev/null
+++ b/pkgs/by-name/de/debian-archive-keyring/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitLab,
+  stdenvNoCC,
+  nix-update-script,
+  jetring,
+  gnupg,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "debian-archive-keyring";
+  version = "2025.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "release-team";
+    repo = "debian-archive-keyring";
+    tag = finalAttrs.version;
+    hash = "sha256-NaVbca1mx0j4hfSncX8hh8PbtB92yGeZUUdp4Nx9JoY=";
+  };
+
+  nativeBuildInputs = [
+    jetring
+    gnupg
+  ];
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  postInstall = ''
+    mv $out/usr/share $out/share
+    rm -d $out/usr
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GnuPG archive keys of the Debian archive";
+    homepage = "https://salsa.debian.org/release-team/debian-archive-keyring";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
