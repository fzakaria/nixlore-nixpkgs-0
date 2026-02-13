From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: init at 1.3.0
Date: Fri, 13 Feb 2026 00:09:09 +0000
Message-ID: <489962.patch.16b5704d1549@nixpkgs.nixlore.dev>
In-Reply-To: <489962@nixpkgs.nixlore.dev>
References: <489962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489962/commits/16b5704d1549ba18d2a3ed0d90297993eca4c9a8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a S3-backed Nix binary cache with garbage collection.

The derivation is mostly taken from https://github.com/Mic92/niks3/blob/main/nix/packages/niks3.nix and adapted for Nixpkgs.

There's an upstream NixOS test I could also port, but chose not to.
---
 pkgs/by-name/ni/niks3/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ni/niks3/package.nix

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
new file mode 100644
index 000000000000..258932f3bfe4
--- /dev/null
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  nix,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "niks3";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Mic92";
+    repo = "niks3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-taQgMTbC+k/b+9mJH5vx7BMM3gKSI+MZWL26ZhePThk=";
+  };
+
+  vendorHash = "sha256-MoYTq1rY1GMmBBP/ypx6DqrHLGtccgsHa+2rpoztI4U=";
+
+  subPackages = [
+    "cmd/niks3"
+    "cmd/niks3-server"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # The niks3 client shells out to `nix path-info` which differs between Nix and Lix; pinning Nix
+  # here allows the format to be consistent. See https://github.com/Mic92/niks3/issues/181
+  postInstall = ''
+    wrapProgram $out/bin/niks3 --prefix PATH : ${lib.makeBinPath [ nix ]}
+  '';
+
+  meta = {
+    description = "S3-backed Nix binary cache with garbage collection";
+    homepage = "https://github.com/Mic92/niks3";
+    changelog = "https://github.com/Mic92/niks3/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mic92
+      philiptaron
+    ];
+    mainProgram = "niks3";
+  };
+})
