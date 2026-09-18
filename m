From: "DanConwayDev" <DanConwayDev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ngit: allow HTTPS checks to select their fixture CA
Date: Fri, 18 Sep 2026 15:07:51 +0000
Message-ID: <564621.patch.5374ac3a0712@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621/commits/5374ac3a0712fafb07fcc23822f07650083ffb88
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git_https fixture overrides SSL_CERT_FILE for its trusted and untrusted
certificate cases. cacert's setup hook also exports NIX_SSL_CERT_FILE, which
Nix's OpenSSL patch prioritizes over SSL_CERT_FILE. The inherited public CA
bundle therefore prevents the trusted local HTTPS clone from succeeding.

Unset NIX_SSL_CERT_FILE before checks. Retain the SSL_CERT_FILE provided by
cacert for ordinary checks, while allowing fixtures to override it per child.
Do not disable verification, change runtime wrappers or skip HTTPS tests.

Validation: with the release's certificates, Nix OpenSSL 3.6.3 rejects the
server when the public Nix CA overrides the fixture, accepts it after the
unset, and still rejects it with an unrelated CA. Formatting, evaluation,
instantiation and whitespace checks pass. Full suite validation awaits CI.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ng/ngit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ng/ngit/package.nix b/pkgs/by-name/ng/ngit/package.nix
index 76c41f7664dc..6e89cb9cdcfd 100644
--- a/pkgs/by-name/ng/ngit/package.nix
+++ b/pkgs/by-name/ng/ngit/package.nix
@@ -97,6 +97,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # CI rendering tests assert plain text, even when the builder has a terminal.
     export CLICOLOR=0
     export CLICOLOR_FORCE=0
+    # Let HTTPS fixtures override SSL_CERT_FILE. Nix's OpenSSL otherwise
+    # prioritizes the inherited NIX_SSL_CERT_FILE over their private test CA.
+    unset NIX_SSL_CERT_FILE
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isUnix ''
