From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsdbflex: init at 1.0.7
Date: Tue, 13 Oct 2026 09:42:53 +0000
Message-ID: <573545.patch.72e082ad64f6@nixpkgs.nixlore.dev>
In-Reply-To: <573545@nixpkgs.nixlore.dev>
References: <573545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573545/commits/72e082ad64f6c9793f1ec07fa25fa559cdbcacf6
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (gpt-6.1-sol)
---
 pkgs/by-name/dn/dnsdbflex/package.nix | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsdbflex/package.nix

diff --git a/pkgs/by-name/dn/dnsdbflex/package.nix b/pkgs/by-name/dn/dnsdbflex/package.nix
new file mode 100644
index 000000000000..ae1cf8b3f1d6
--- /dev/null
+++ b/pkgs/by-name/dn/dnsdbflex/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  curl,
+  jansson,
+  nix-update-script,
+  testers,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dnsdbflex";
+  version = "1.0.7";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "farsightsec";
+    repo = "dnsdbflex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+6Qrhkfm824/F/LBw4VZmeZUeTEriIHak5D4ryaiGJQ=";
+  };
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "dnsdbflex -v";
+    };
+  };
+
+  nativeBuildInputs = [
+    curl # curl-config
+  ];
+
+  buildInputs = [
+    curl
+    jansson
+  ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp dnsdbflex $out/bin
+    mkdir -p $out/man/man1
+    cp dnsdbflex.man $out/man/man1/dnsdbflex.1
+    runHook postInstall
+  '';
+
+  extraOutputsToInstall = [ "man" ];
+
+  meta = {
+    description = "Command line tool to use the DNSDB Flexible Search API extensions";
+    homepage = "https://github.com/farsightsec/dnsdbflex";
+    changelog = "https://github.com/farsightsec/dnsdbflex/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ x123 ];
+    mainProgram = "dnsdbflex";
+    platforms = lib.platforms.unix;
+  };
+})
