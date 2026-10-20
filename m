From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: use only the system CA store
Date: Tue, 20 Oct 2026 22:33:26 +0000
Message-ID: <576578.patch.c0d6f39af526@nixpkgs.nixlore.dev>
In-Reply-To: <576578@nixpkgs.nixlore.dev>
References: <576578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576578/commits/c0d6f39af526b75959829ba3281444facea61202
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set CLAUDE_CODE_CERT_STORE=system by default in the wrapper.
Claude Code then trusts only the system store (SSL_CERT_FILE or
/etc/ssl/certs) and not the Mozilla roots bundled in Bun.
A cacert update now also updates the trust of claude-code.
Users can still override the value.

Assisted-by: Claude Code (claude-opus-5)
(cherry picked from commit d1f1777a849eb54cc5d08f04e69a437d678c4635)
---
 pkgs/by-name/cl/claude-code/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 384e206b8040..2a11113037ff 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default FORCE_AUTOUPDATE_PLUGINS 1 \
       --set DISABLE_INSTALLATION_CHECKS 1 \
       --set USE_BUILTIN_RIPGREP 0 \
+      --set-default CLAUDE_CODE_CERT_STORE system \
       ${lib.optionalString stdenv.hostPlatform.isLinux ''
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ alsa-lib ]} \
       ''}--prefix PATH : ${
