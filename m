From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin-ffmpeg: fix build on Darwin
Date: Sat, 07 Nov 2026 16:30:24 +0000
Message-ID: <584563.patch.73c0b952d796@nixpkgs.nixlore.dev>
In-Reply-To: <584563@nixpkgs.nixlore.dev>
References: <584563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584563/commits/73c0b952d796b864056b09b2bf4f8742a11c7e8a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot:gpt-6.1-sol
---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 667e399b20a9..68868dbdedaa 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -40,6 +40,11 @@ in
       done
 
       ${old.postPatch or ""}
+
+      # Avoid a collision with libc++'s <version> on case-insensitive filesystems.
+      mv VERSION{,.bak}
+      substituteInPlace ffbuild/version.sh \
+        --replace-fail "cat VERSION" "cat VERSION.bak"
     '';
 
     meta = {
