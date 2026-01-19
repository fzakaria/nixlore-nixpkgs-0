From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-session: replace upstream's assignment of SSH_AUTH_SOCK with what nixpkgs uses
Date: Mon, 19 Jan 2026 12:39:20 +0000
Message-ID: <481624.patch.774a1f4e6e4d@nixpkgs.nixlore.dev>
In-Reply-To: <481624@nixpkgs.nixlore.dev>
References: <481624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481624/commits/774a1f4e6e4d1a5e79d3d3996a65e14b589885cb
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index 1060f929fe6f..8b8cedf74894 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -35,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace data/start-cosmic \
       --replace-fail '/usr/bin/cosmic-session' "${placeholder "out"}/bin/cosmic-session" \
+      --replace-fail 'export SSH_AUTH_SOCK="/run/user/$(id -u)/keyring/ssh"' 'export SSH_AUTH_SOCK="/run/user/$(id -u)/gcr/ssh"' \
       --replace-fail '/usr/bin/dbus-run-session' "${lib.getBin dbus}/bin/dbus-run-session"
     substituteInPlace data/cosmic.desktop \
       --replace-fail '/usr/bin/start-cosmic' "${placeholder "out"}/bin/start-cosmic"
