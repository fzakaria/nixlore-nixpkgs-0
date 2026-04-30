From: =?utf-8?q?S=C3=A9bastien_Guimmara?= <sebastien.guimmara@oslandia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-color-output: fix changelog URL
Date: Thu, 30 Apr 2026 07:03:52 +0000
Message-ID: <514975.patch.a36355b3f469@nixpkgs.nixlore.dev>
In-Reply-To: <514975@nixpkgs.nixlore.dev>
References: <514975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514975/commits/a36355b3f46977fe117742f07e230683f8179d65
X-GitHub-Login: sguimmara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to inconsistent tag naming (some have the 'v' prefix, some don't),
the URL to the newer releases was broken.

This was noticed by #514132
---
 pkgs/by-name/do/docker-color-output/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
index 45b1918d3ae7..7136174ab2cc 100644
--- a/pkgs/by-name/do/docker-color-output/package.nix
+++ b/pkgs/by-name/do/docker-color-output/package.nix
@@ -12,6 +12,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "devemio";
     repo = "docker-color-output";
+    # Warning: tag names are inconsistent: some have the 'v' prefix, some don't.
     tag = "v${finalAttrs.version}";
     hash = "sha256-Rpym9YckgJ583zgPpC/mQW1IGgQUppemFhAecgy3M8A=";
   };
@@ -31,7 +32,9 @@ buildGoModule (finalAttrs: {
     mainProgram = "docker-color-output";
     license = lib.licenses.mit;
     homepage = "https://github.com/devemio/docker-color-output";
-    changelog = "https://github.com/devemio/docker-color-output/releases/tag/${finalAttrs.version}";
+    # Note that due to inconsistent tag names (see above comment),
+    # we might want to check the URL before committing.
+    changelog = "https://github.com/devemio/docker-color-output/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ sguimmara ];
   };
 })
