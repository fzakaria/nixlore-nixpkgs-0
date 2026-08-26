From: "Max Koon" <22125083+k2on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termpicker: init at 1.5.2
Date: Wed, 26 Aug 2026 19:01:28 +0000
Message-ID: <556807.patch.26e78577759b@nixpkgs.nixlore.dev>
In-Reply-To: <556807@nixpkgs.nixlore.dev>
References: <556807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556807/commits/26e78577759ba9c5292924e681dbfe99b57fdb63
X-GitHub-Login: k2on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termpicker/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/te/termpicker/package.nix

diff --git a/pkgs/by-name/te/termpicker/package.nix b/pkgs/by-name/te/termpicker/package.nix
new file mode 100644
index 000000000000..d818380cd069
--- /dev/null
+++ b/pkgs/by-name/te/termpicker/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "termpicker";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "ChausseBenjamin";
+    repo = "termpicker";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-tUmd+GotimE8CrL6sJG7+uREnZAUsd2fEkH31575hFc=";
+  };
+
+  vendorHash = "sha256-M5YZaJdv9D8NkwD+T8tAtGH5P4IKcgjqpUoKVfLo+C0=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    $out/bin/termpicker docs --format man > termpicker.1
+    installManPage termpicker.1
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A color picker for the terminal";
+    homepage = "https://github.com/ChausseBenjamin/termpicker";
+    license = lib.licenses.beerware;
+    mainProgram = "termpicker";
+    maintainers = with lib.maintainers; [ k2on ];
+  };
+})
