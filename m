From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: add zlib to FHS environment
Date: Mon, 30 Nov 2026 17:09:32 +0000
Message-ID: <595673.patch.6b95d48185da@nixpkgs.nixlore.dev>
In-Reply-To: <595673@nixpkgs.nixlore.dev>
References: <595673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595673/commits/6b95d48185da1cc6623e53add96f39c8cee7a30a
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Android Gradle Plugin starts UTP workers with a sanitized environment, so the zlib path in LD_LIBRARY_PATH is not available to the worker's Java process. Put libz.so.1 in the FHS /lib search path instead.
Else on-device Android tests fail due to missing zlib
Closes https://github.com/NixOS/nixpkgs/issues/595303
---
 pkgs/applications/editors/android-studio/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/android-studio/linux.nix b/pkgs/applications/editors/android-studio/linux.nix
index 4ea463cfecdb..ef46efd16c74 100644
--- a/pkgs/applications/editors/android-studio/linux.nix
+++ b/pkgs/applications/editors/android-studio/linux.nix
@@ -235,6 +235,8 @@ let
     inherit version;
     multiPkgs = pkgs: [
       ncurses5
+      # Needed when we are using IDE managed JDKs
+      zlib
 
       # Flutter can only search for certs Fedora-way.
       (runCommand "fedoracert" { } ''
