From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] degit: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:10 +0000
Message-ID: <589506.patch.7b1994514151@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/7b19945141516f5134f0fdd9c49c95e7db2b1565
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/de/degit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/degit/package.nix b/pkgs/by-name/de/degit/package.nix
index fd5a820f4ac6..b537ac68fb3d 100644
--- a/pkgs/by-name/de/degit/package.nix
+++ b/pkgs/by-name/de/degit/package.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
         bun install \
           --backend=copyfile \
           --cpu="*" \
+          --libc="*" \
           --frozen-lockfile \
           --ignore-scripts \
           --no-progress \
