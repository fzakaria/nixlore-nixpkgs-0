From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] biliup: init at 1.3.4
Date: Wed, 28 Oct 2026 14:20:03 +0000
Message-ID: <580073.patch.306dac1a8315@nixpkgs.nixlore.dev>
In-Reply-To: <580073@nixpkgs.nixlore.dev>
References: <580073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580073/commits/306dac1a83154047cac10ae183b0ca495a0f8945
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biliup/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/bi/biliup/package.nix

diff --git a/pkgs/by-name/bi/biliup/package.nix b/pkgs/by-name/bi/biliup/package.nix
new file mode 100644
index 000000000000..48ae5a3bf311
--- /dev/null
+++ b/pkgs/by-name/bi/biliup/package.nix
@@ -0,0 +1,36 @@
+{
+  biliup-unwrapped,
+  lib,
+  makeWrapper,
+  runCommand,
+
+  optionalDeps ? [
+    ffmpeg-headless
+    streamlink
+    yt-dlp
+  ],
+  ffmpeg-headless,
+  streamlink,
+  yt-dlp,
+}:
+runCommand "biliup"
+  {
+    pname = "biliup";
+    inherit (biliup-unwrapped) version;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    passthru.unwrapped = biliup-unwrapped;
+
+    meta = (biliup-unwrapped.meta or { }) // {
+      description = biliup-unwrapped.meta.description;
+    };
+  }
+  ''
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe biliup-unwrapped} "$out/bin/biliup" \
+      --prefix PATH : ${lib.makeBinPath optionalDeps}
+  ''
