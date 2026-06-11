From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mastodon: enable `__structuredAttrs` and `strictDeps`
Date: Thu, 11 Jun 2026 19:46:55 +0000
Message-ID: <530840.patch.c81ce75edda3@nixpkgs.nixlore.dev>
In-Reply-To: <530840@nixpkgs.nixlore.dev>
References: <530840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530840/commits/c81ce75edda3e2ff01b744273986aa77d3d2b223
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mastodon/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index 3a211fdc08b6..00b2e6c80870 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -30,6 +30,9 @@ in
 stdenv.mkDerivation rec {
   inherit pname version;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = srcOverride;
 
   mastodonGems = bundlerEnv {
