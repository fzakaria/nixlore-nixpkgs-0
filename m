From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yt-dlp: fix impersonation with curl-cffi
Date: Sun, 09 Nov 2025 15:17:33 +0000
Message-ID: <460076.patch.70e05cb799e9@nixpkgs.nixlore.dev>
In-Reply-To: <460076@nixpkgs.nixlore.dev>
References: <460076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460076/commits/70e05cb799e96e86c741e7496ec17b6b9c6b066e
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index a54f623a3b51..d2a373f2ac08 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -32,6 +32,10 @@ python3Packages.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace yt_dlp/version.py \
       --replace-fail "UPDATE_HINT = None" 'UPDATE_HINT = "Nixpkgs/NixOS likely already contain an updated version.\n       To get it run nix-channel --update or nix flake update in your config directory."'
+    # Until yt-dlp supports curl-cffi 0.14.x, this patch is needed:
+    substituteInPlace yt_dlp/networking/_curlcffi.py \
+      --replace-fail "if curl_cffi_version != (0, 5, 10) and not (0, 10) <= curl_cffi_version < (0, 14)" \
+      "if curl_cffi_version != (0, 5, 10) and not (0, 10) <= curl_cffi_version"
   '';
 
   build-system = with python3Packages; [ hatchling ];
@@ -98,6 +102,14 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   postInstall = ''
+    # Check for "unsupported" string in yt-dlp -v output.
+    output=$($out/bin/yt-dlp -v 2>&1 || true)
+    if echo $output | grep -q "unsupported"; then
+      echo "ERROR: Found \"unsupported\" string in yt-dlp -v output."
+      exit 1
+    fi
+  ''
+  + ''
     installManPage yt-dlp.1
 
     installShellCompletion \
