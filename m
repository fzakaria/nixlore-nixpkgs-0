From: "Tomkoid" <tomkoid@tomkoid.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yadal: init at 0.3.0
Date: Sat, 08 Aug 2026 13:53:07 +0000
Message-ID: <550491.patch.f8f7c9776bb7@nixpkgs.nixlore.dev>
In-Reply-To: <550491@nixpkgs.nixlore.dev>
References: <550491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550491/commits/f8f7c9776bb7d4d24901e0305d7699b302c9aeb0
X-GitHub-Login: tomkoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadal/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ya/yadal/package.nix

diff --git a/pkgs/by-name/ya/yadal/package.nix b/pkgs/by-name/ya/yadal/package.nix
new file mode 100644
index 000000000000..45172a24215c
--- /dev/null
+++ b/pkgs/by-name/ya/yadal/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+
+  makeBinaryWrapper,
+  ffmpeg,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yadal";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "tomkoid";
+    repo = "yadal";
+    tag = finalAttrs.version;
+    hash = "sha256-TgM1xhk47x8Bl8gITCmM05ilZH9E29DuWBIg5bPbpyU=";
+  };
+
+  cargoHash = "sha256-pOmko/ec5YbZ47j+EnYKm5lYN1fDmmjAV62OV641Y+s=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/yadal \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+  '';
+
+  meta = {
+    description = "Yet another TIDAL Hi-Res audio downloader for the CLI";
+    homepage = "https://codeberg.org/tomkoid/yadal";
+    license = lib.licenses.gpl3Only;
+    changelog = "https://codeberg.org/tomkoid/yadal/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ tomkoid ];
+    mainProgram = "yadal";
+  };
+})
