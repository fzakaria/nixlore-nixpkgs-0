From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] beyond-identity: use --replace-fail
Date: Mon, 19 Oct 2026 12:30:44 +0000
Message-ID: <575981.patch.0b2ec14bfe26@nixpkgs.nixlore.dev>
In-Reply-To: <575981@nixpkgs.nixlore.dev>
References: <575981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575981/commits/0b2ec14bfe2680d7c563df30244cc7bf2d460109
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beyond-identity/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/beyond-identity/package.nix b/pkgs/by-name/be/beyond-identity/package.nix
index f53a24c97ae9..1535cd90e1ed 100644
--- a/pkgs/by-name/be/beyond-identity/package.nix
+++ b/pkgs/by-name/be/beyond-identity/package.nix
@@ -60,17 +60,17 @@ let
     postFixup = ''
       substituteInPlace \
         $out/share/applications/com.beyondidentity.endpoint.BeyondIdentity.desktop \
-        --replace /usr/bin/ $out/bin/
+        --replace-fail /usr/bin/ $out/bin/
       substituteInPlace \
         $out/share/applications/com.beyondidentity.endpoint.webserver.BeyondIdentity.desktop \
-        --replace /opt/ $out/opt/
+        --replace-fail /opt/ $out/opt/
       substituteInPlace \
         $out/opt/beyond-identity/bin/byndid-web \
-        --replace /opt/ $out/opt/
+        --replace-fail /opt/ $out/opt/
       substituteInPlace \
         $out/bin/beyond-identity \
-        --replace /opt/ $out/opt/ \
-        --replace /usr/bin/gtk-launch ${gtk3}/bin/gtk-launch
+        --replace-fail /opt/ $out/opt/ \
+        --replace-fail /usr/bin/gtk-launch ${gtk3}/bin/gtk-launch
     '';
   };
 in
