From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] beyond-identity: launch URL handler through the FHS wrapper
Date: Mon, 19 Oct 2026 12:30:45 +0000
Message-ID: <575981.patch.55b21ed0bd5e@nixpkgs.nixlore.dev>
In-Reply-To: <575981@nixpkgs.nixlore.dev>
References: <575981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575981/commits/55b21ed0bd5ecfbfe368b6ff2a6ea3088de3df02
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beyond-identity/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beyond-identity/package.nix b/pkgs/by-name/be/beyond-identity/package.nix
index 1535cd90e1ed..27ea459d19f8 100644
--- a/pkgs/by-name/be/beyond-identity/package.nix
+++ b/pkgs/by-name/be/beyond-identity/package.nix
@@ -90,8 +90,15 @@ buildFHSEnv {
     polkit_gnome
   ];
 
+  # The URL handler is launched from the browser, outside the FHS env, so it
+  # must go through the wrapper or byndid fails to start (stub-ld).
   extraInstallCommands = ''
-    ln -s ${beyond-identity}/share $out
+    mkdir -p $out/share
+    cp -r ${beyond-identity}/share/. $out/share
+    chmod -R u+w $out/share
+    substituteInPlace \
+      $out/share/applications/com.beyondidentity.endpoint.BeyondIdentity.desktop \
+      --replace-fail ${beyond-identity}/bin/beyond-identity $out/bin/beyond-identity
   '';
 
   runScript = "beyond-identity";
