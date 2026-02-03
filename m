From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome: mark as vulnerable on Darwin
Date: Tue, 03 Feb 2026 23:59:30 +0000
Message-ID: <486763.patch.0ced72606737@nixpkgs.nixlore.dev>
In-Reply-To: <486763@nixpkgs.nixlore.dev>
References: <486763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486763/commits/0ced72606737c5c5ea4bed41565258bab4b4070e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2683eb87600cc14e22fae37e0aaea1658e428845)
---
 pkgs/by-name/go/google-chrome/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 87ed605d086c..cb7d79c82015 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -324,6 +324,9 @@ let
     changelog = "https://chromereleases.googleblog.com/";
     description = "Freeware web browser developed by Google";
     homepage = "https://www.google.com/chrome/browser/";
+    knownVulnerabilities = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      "Out of date, because the updater (pkgs/by-name/go/google-chrome/update.sh) has stopped working, and there does not seem to be another way to get stable URLs to particular Chrome versions."
+    ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       iedame
