From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gow: init at 0-unstable-2025-08-13
Date: Mon, 18 Aug 2025 22:36:10 +0000
Message-ID: <434858.patch.4c75542c6441@nixpkgs.nixlore.dev>
In-Reply-To: <434858@nixpkgs.nixlore.dev>
References: <434858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434858/commits/4c75542c64411e50e02a3c6d5ccbb805366a8042
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/by-name/go/gow/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/go/gow/package.nix

diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
new file mode 100644
index 000000000000..0d6ffc81d47b
--- /dev/null
+++ b/pkgs/by-name/go/gow/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  go,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gow";
+  version = "0-unstable-2025-08-13";
+
+  src = fetchFromGitHub {
+    owner = "mitranim";
+    repo = "gow";
+    rev = "466e175ff6996eba082cb86ac7b43fc5f8f9c766";
+    hash = "sha256-vfJ6AFkCeyGKWF/a26ulyErCjCng+uHJlLyRfBmtLs0=";
+  };
+
+  vendorHash = "sha256-L7H3tZQXfeDtWLMvxSMf4/Oez8OV5Q+NhKLkJ991sNA=";
+
+  # This is required for wrapProgram.
+  allowGoReference = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/gow --prefix PATH : ${lib.makeBinPath [ go ]}
+  '';
+
+  meta = {
+    homepage = "https://github.com/mitranim/gow";
+    description = "Missing watch mode for Go commands";
+    mainProgram = "gox";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ baloo ];
+  };
+})
