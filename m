From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] hunk: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:16 +0000
Message-ID: <589506.patch.030232e84c4a@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/030232e84c4a800906f16277e20c4a1230c7d2e8
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/hu/hunk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index 30fce4c874d0..d073e8d80e3e 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -38,6 +38,7 @@ let
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
       bun install \
         --cpu="*" \
+        --libc="*" \
         --frozen-lockfile \
         --ignore-scripts \
         --no-progress \
