From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: enable ladspa-sdk only on linux to fix darwin build
Date: Mon, 21 Sep 2026 18:38:56 +0000
Message-ID: <565621.patch.6fa30b47a8fa@nixpkgs.nixlore.dev>
In-Reply-To: <565621@nixpkgs.nixlore.dev>
References: <565621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565621/commits/6fa30b47a8fa11b4c5b4fe9a5dc21cc35f9f11c2
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox_ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index a94ec98e06c9..82c43d53bd4e 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -15,7 +15,7 @@
   flac,
   enableFFTW ? true,
   fftw,
-  enableLadspa ? true,
+  enableLadspa ? stdenv.hostPlatform.isLinux,
   ladspa-sdk,
   enableLame ? config.sox.enableLame or false,
   lame,
