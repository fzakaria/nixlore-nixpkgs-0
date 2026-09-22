From: =?utf-8?q?Iv=C3=A1n_SZKIBA?= <szkiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xk6: add go as a runtime dependency
Date: Tue, 22 Sep 2026 13:16:24 +0000
Message-ID: <565840.patch.190efbe345fa@nixpkgs.nixlore.dev>
In-Reply-To: <565840@nixpkgs.nixlore.dev>
References: <565840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565840/commits/190efbe345fa29dface4089da6b51b7ff28f1e6c
X-GitHub-Login: szkiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xk6 build/run/new shell out to the go toolchain (go build, go list,
go mod, ...) to compile custom k6 binaries. Wrap the binary so go is
on PATH automatically instead of requiring it installed separately.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/xk/xk6/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
index e104e1b98e89..f761900138cb 100644
--- a/pkgs/by-name/xk/xk6/package.nix
+++ b/pkgs/by-name/xk/xk6/package.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   nix-update-script,
   installShellFiles,
+  makeWrapper,
+  go,
 }:
 
 buildGoModule rec {
@@ -24,6 +26,17 @@ buildGoModule rec {
 
   ldflags = [ "-X go.k6.io/xk6/internal/cmd.version=${version}" ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ go ];
+
+  # xk6 shells out to the go compiler at runtime to build k6 binaries
+  allowGoReference = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/xk6 --prefix PATH : ${lib.makeBinPath [ go ]}
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
