From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: do not define gtk_modules in darwin
Date: Thu, 23 Oct 2025 10:25:39 +0000
Message-ID: <454842.patch.bbf1c769252a@nixpkgs.nixlore.dev>
In-Reply-To: <454842@nixpkgs.nixlore.dev>
References: <454842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454842/commits/bbf1c769252adcd3d0411b670f7da86d5d508a3c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing an unnecessary dependency in libcanberra-gtk3 being
added to the wrapper.

Right now gtk3 derivation is broken so firefox is broken in
aarch64-darwin, but even if gtk3 was working having an unnecessary
dependency being added is a waste of storage.

This commit fixes it.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index be43ccc85ad6..c144a5076e75 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -116,7 +116,7 @@ let
         ++ lib.optional smartcardSupport opensc
         ++ pkcs11Modules
         ++ lib.optionals (!isDarwin) gtk_modules;
-      gtk_modules = [ libcanberra-gtk3 ];
+      gtk_modules = lib.optionals (!isDarwin) [ libcanberra-gtk3 ];
 
       # Darwin does not rename bundled binaries
       launcherName = "${applicationName}${lib.optionalString (!isDarwin) nameSuffix}";
