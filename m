From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] home-assistant-custom-lovelace-modules.navbar-card: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:30 +0000
Message-ID: <589506.patch.5c27cf4777ec@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/5c27cf4777ecbbf3d07cf14a2076acb578fe0505
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 .../custom-lovelace-modules/navbar-card/package.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index 7e428c9e7873..70ec2069f25d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
 
       bun install \
+        --cpu="*" \
+        --os="*" \
+        --libc="*" \
         --force \
         --frozen-lockfile \
         --ignore-scripts \
