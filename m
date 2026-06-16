From: "David van Munster" <david@samb.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-screen-recorder: fix hardcoded binary in service
Date: Tue, 16 Jun 2026 00:19:05 +0000
Message-ID: <532140.patch.81a49953b532@nixpkgs.nixlore.dev>
In-Reply-To: <532140@nixpkgs.nixlore.dev>
References: <532140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532140/commits/81a49953b532f89d9d99c1b542ffcf28357c5ad5
X-GitHub-Login: dmun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpu-screen-recorder: use --replace-warn
---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index f7c6d3b06211..630e1aae7624 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -84,6 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
       }" \
       --prefix PATH : "${wrapperDir}" \
       --suffix PATH : "$out/bin"
+    substituteInPlace $out/lib/systemd/user/gpu-screen-recorder.service \
+      --replace-fail "ExecStart=gpu-screen-recorder" "ExecStart=$out/bin/gpu-screen-recorder"
   '';
 
   passthru.updateScript = gitUpdater { };
