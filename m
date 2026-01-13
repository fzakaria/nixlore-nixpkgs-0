From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: fix after libvips 8.18.0 bump
Date: Tue, 13 Jan 2026 16:59:12 +0000
Message-ID: <479748.patch.119eaa4af4ff@nixpkgs.nixlore.dev>
In-Reply-To: <479748@nixpkgs.nixlore.dev>
References: <479748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479748/commits/119eaa4af4ff3e63862b72435393280d9971c4fc
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://git.pleroma.social/pleroma/pleroma/-/issues/3393

Fixes https://github.com/NixOS/nixpkgs/issues/474843
---
 pkgs/by-name/pl/pleroma/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index e9d07ffe1355..0a05709893d2 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -126,6 +126,14 @@ beamPackages.mixRelease rec {
       syslog = prev.syslog.override { buildPlugins = with beamPackages; [ pc ]; };
 
       vix = prev.vix.override {
+        # TOREMOVE override when upstream bumps the dependency. See
+        # https://git.pleroma.social/pleroma/pleroma/-/issues/3393
+        src = fetchFromGitHub {
+          owner = "akash-akya";
+          repo = "vix";
+          tag = "v0.36.0";
+          hash = "sha256-14gqzu5TBbgrqCU4+qz0jWCK6Ar5JvmKKLcfgz5BHtw=";
+        };
         nativeBuildInputs = [ pkg-config ];
         buildInputs = [
           vips
