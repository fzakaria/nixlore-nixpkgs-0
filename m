From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elephant: init at 2.1.1
Date: Sat, 11 Oct 2025 11:51:59 +0000
Message-ID: <450973.patch.aaceaa722870@nixpkgs.nixlore.dev>
In-Reply-To: <450973@nixpkgs.nixlore.dev>
References: <450973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450973/commits/aaceaa722870e11474f7e447c47de63be8ea1280
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/abenz1267/elephant
---
 pkgs/by-name/el/elephant/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/el/elephant/package.nix

diff --git a/pkgs/by-name/el/elephant/package.nix b/pkgs/by-name/el/elephant/package.nix
new file mode 100644
index 000000000000..01970aa2a9dc
--- /dev/null
+++ b/pkgs/by-name/el/elephant/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGo125Module,
+  fetchFromGitHub,
+  fd,
+  makeWrapper,
+  protoc-gen-go,
+  protobuf,
+}:
+buildGo125Module (finalAttrs: {
+  pname = "elephant";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "abenz1267";
+    repo = "elephant";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KsftBsOJ22B4TU24mmIUyVRMBnjR7Eh5QJsT9aiZ58k=";
+  };
+
+  vendorHash = "sha256-shdrMMCdAntH/V1wWHG6kBYWf3Kn4DNimHyCtLrWIWE=";
+
+  buildInputs = [
+    protobuf
+  ];
+
+  nativeBuildInputs = [
+    protoc-gen-go
+    makeWrapper
+  ];
+
+  # Build from cmd/elephant/elephant.go
+  subPackages = [
+    "cmd/elephant"
+  ];
+
+  postFixup = ''
+     wrapProgram $out/bin/elephant \
+       --prefix PATH : ${lib.makeBinPath [ fd ]}
+  '';
+
+  meta = {
+    description = "Data provider service and backend for building custom application launchers";
+    homepage = "https://github.com/abenz1267/elephant";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
