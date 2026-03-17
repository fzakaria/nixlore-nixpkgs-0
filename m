From: "laksith19" <git@laksith19.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tronbyt-server: init at 2.2.3
Date: Tue, 17 Mar 2026 16:39:27 +0000
Message-ID: <500765.patch.b2b2191e4019@nixpkgs.nixlore.dev>
In-Reply-To: <500765@nixpkgs.nixlore.dev>
References: <500765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500765/commits/b2b2191e4019cfba757a39d1701e998f463aff64
X-GitHub-Login: laksith19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tronbyt-server/package.nix | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/tr/tronbyt-server/package.nix

diff --git a/pkgs/by-name/tr/tronbyt-server/package.nix b/pkgs/by-name/tr/tronbyt-server/package.nix
new file mode 100644
index 000000000000..baac4ac81fa5
--- /dev/null
+++ b/pkgs/by-name/tr/tronbyt-server/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoLatestModule,
+  libwebp,
+  nix-update-script,
+}:
+buildGoLatestModule (finalAttrs: {
+  pname = "tronbyt-server";
+  version = "2.2.3";
+  buildInputs = [ libwebp ];
+  postInstall = ''
+    mv $out/bin/server $out/bin/tronbyt-server
+  '';
+  ldflags = [
+    "-X 'tronbyt-server/internal/version.Version=v${finalAttrs.version}'"
+    "-X 'tronbyt-server/internal/version.Commit=v${finalAttrs.version}'"
+  ];
+  subPackages = [ "cmd/server" ];
+  src = fetchFromGitHub {
+    owner = "tronbyt";
+    repo = "server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uAOwI553F3YzJk7rwoZec/F2kD29kvcL5t44eORyFJw=";
+  };
+  vendorHash = "sha256-+/JPI6RqxfSbR9SIQuEvMMc2k8gSVZvMIlU/MnC2WmA=";
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Tronbyt server -- an alternate self hosted server for Tidbyt compatible devices";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/tronbyt/server";
+    maintainers = [ lib.maintainers.laksith19 ];
+    mainProgram = "tronbyt-server";
+    platforms = lib.platforms.unix;
+  };
+})
