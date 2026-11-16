From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/meson: correct cpu_family value for AArch64
Date: Mon, 16 Nov 2026 01:56:36 +0000
Message-ID: <588847.patch.20ebbfe736e9@nixpkgs.nixlore.dev>
In-Reply-To: <588847@nixpkgs.nixlore.dev>
References: <588847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588847/commits/20ebbfe736e90401bc45d7c55e03d689eddc5dbf
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for aarch64-darwin cross-compilation to work, as the
uname fallback is arm64 instead of aarch64 [1].

[1]: https://gist.github.com/al3xtjames/f1190ff1deea007ffae7a19a1373a752#file-libopus-arm64-apple-darwin-1-6-1-drv-log-L20
---
 pkgs/build-support/lib/meson.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
index e6ae12392eec..8d6bde448916 100644
--- a/pkgs/build-support/lib/meson.nix
+++ b/pkgs/build-support/lib/meson.nix
@@ -9,6 +9,8 @@ let
     with platform;
     if isAarch32 then
       "arm"
+    else if isAarch64 then
+      "aarch64"
     else if isx86_32 then
       "x86"
     else if isPower64 then
