From: "BeiyanYunyi" <14120445+BeiyanYunyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima: fix guestagents resolvement with specifying an empty argv0
Date: Fri, 18 Jul 2025 13:22:52 +0000
Message-ID: <426377.patch.df24587d71d7@nixpkgs.nixlore.dev>
In-Reply-To: <426377@nixpkgs.nixlore.dev>
References: <426377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426377/commits/df24587d71d7d3818683eab3c5da894e31851719
X-GitHub-Login: BeiyanYunyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index 1bb3b3c6fd06..854be3192e97 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -74,7 +74,8 @@ buildGoModule (finalAttrs: {
       mkdir -p $out
       cp -r _output/* $out
       wrapProgram $out/bin/limactl \
-        --prefix PATH : ${lib.makeBinPath [ qemu ]}
+        --prefix PATH : ${lib.makeBinPath [ qemu ]}\
+        --argv0
     ''
     + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       installShellCompletion --cmd limactl \
