From: "Carl Andersson" <git@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use default python3 for kluctl
Date: Thu, 16 Oct 2025 08:53:41 +0000
Message-ID: <452519.patch.f5ac5743fc70@nixpkgs.nixlore.dev>
In-Reply-To: <452519@nixpkgs.nixlore.dev>
References: <452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452519/commits/f5ac5743fc70c8d67df7edf137c01f0b05ccb36c
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note from kluctl author (codablock @ github):
Well, the version you see in Nix is tested properly…that’s basically all
about it :)
In theory, it should work with more recent versions. It’s
not demanding much of Python, it must basically only be compatible to
the Jinja2 version used.
---
 pkgs/by-name/kl/kluctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/kluctl/package.nix b/pkgs/by-name/kl/kluctl/package.nix
index 4f901e00ba24..3299dc27aa9d 100644
--- a/pkgs/by-name/kl/kluctl/package.nix
+++ b/pkgs/by-name/kl/kluctl/package.nix
@@ -7,7 +7,7 @@
   installShellFiles,
   testers,
   makeWrapper,
-  python310,
+  python3,
 }:
 
 buildGoModule (finalAttrs: {
@@ -52,7 +52,7 @@ buildGoModule (finalAttrs: {
       mv $out/bin/{cmd,kluctl}
       wrapProgram $out/bin/kluctl \
         --set KLUCTL_USE_SYSTEM_PYTHON 1 \
-        --prefix PATH : '${lib.makeBinPath [ python310 ]}'
+        --prefix PATH : '${lib.makeBinPath [ python3 ]}'
       installShellCompletion --cmd kluctl \
         --bash <(${emulator} $out/bin/kluctl completion bash) \
         --fish <(${emulator} $out/bin/kluctl completion fish) \
