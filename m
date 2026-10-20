From: "Samuel Hopstock" <masrepus97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aperture-cli: init at 0.1.0
Date: Tue, 20 Oct 2026 18:54:28 +0000
Message-ID: <576505.patch.dbeb13824821@nixpkgs.nixlore.dev>
In-Reply-To: <576505@nixpkgs.nixlore.dev>
References: <576505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576505/commits/dbeb13824821f0d4e5635804be576d579c05bf41
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aperture-cli/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ap/aperture-cli/package.nix

diff --git a/pkgs/by-name/ap/aperture-cli/package.nix b/pkgs/by-name/ap/aperture-cli/package.nix
new file mode 100644
index 000000000000..173d94edc9a3
--- /dev/null
+++ b/pkgs/by-name/ap/aperture-cli/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "aperture-cli";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tailscale";
+    repo = "aperture-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RxXEHd73j+Cef9GZk3pKjv7T3a60lGSi4vreKDW3JUU=";
+  };
+
+  vendorHash = "sha256-OEBKpEwaQ9ehSHDlkZjRoP2gRQByJK9Ikpe2nhIKzAg=";
+
+  subPackages = [ "cmd/aperture" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.buildVersion=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    ln -s aperture $out/bin/aperture-cli
+  '';
+
+  meta = {
+    description = "Agentic coding launcher for Aperture";
+    homepage = "https://github.com/tailscale/aperture-cli";
+    changelog = "https://github.com/tailscale/aperture-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ Masrepus ];
+    mainProgram = "aperture";
+  };
+})
