From: "alsaghir" <ahmedalsaghirxyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-app: fix StartupWMClass after binary rename
Date: Tue, 06 Oct 2026 19:06:35 +0000
Message-ID: <570979.patch.f00fb441164e@nixpkgs.nixlore.dev>
In-Reply-To: <570979@nixpkgs.nixlore.dev>
References: <570979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570979/commits/f00fb441164e909e4daa50b2a69a8716b329976a
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main executable is renamed from `github` to `github-copilot-app`,
so the window's WM_CLASS / Wayland app_id becomes `github-copilot-app`.
The desktop file did not reflect this, so GNOME could not match the
running window to its desktop entry and showed a generic icon.
---
 pkgs/by-name/gi/github-copilot-app/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index 097a48f3282e..91cc9ab178f2 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -111,7 +111,8 @@ stdenv.mkDerivation {
 
         # Update desktop file to use the new executable name
         substituteInPlace $out/share/applications/*.desktop \
-          --replace-fail "Exec=github" "Exec=github-copilot-app"
+          --replace-fail "Exec=github" "Exec=github-copilot-app" \
+          --replace-fail "StartupWMClass=github" "StartupWMClass=github-copilot-app"
       ''
   )
   + ''
