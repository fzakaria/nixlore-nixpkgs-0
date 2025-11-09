From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yt-dlp: add checkPhase to detect unsupported library
Date: Sun, 09 Nov 2025 15:17:34 +0000
Message-ID: <460076.patch.d2862efc9e93@nixpkgs.nixlore.dev>
In-Reply-To: <460076@nixpkgs.nixlore.dev>
References: <460076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460076/commits/d2862efc9e9391af4151a5aed5b8629880150632
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index d2a373f2ac08..15d8ec8ac8e8 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -98,18 +98,16 @@ python3Packages.buildPythonApplication rec {
       ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"''
     ];
 
-  # Requires network
-  doCheck = false;
-
-  postInstall = ''
+  checkPhase = ''
     # Check for "unsupported" string in yt-dlp -v output.
     output=$($out/bin/yt-dlp -v 2>&1 || true)
     if echo $output | grep -q "unsupported"; then
       echo "ERROR: Found \"unsupported\" string in yt-dlp -v output."
       exit 1
     fi
-  ''
-  + ''
+  '';
+
+  postInstall = ''
     installManPage yt-dlp.1
 
     installShellCompletion \
