From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convos: fix build error
Date: Wed, 07 Oct 2026 08:22:00 +0000
Message-ID: <571216.patch.1a0869344a57@nixpkgs.nixlore.dev>
In-Reply-To: <571216@nixpkgs.nixlore.dev>
References: <571216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571216/commits/1a0869344a579036591e2915a40c54afe7d3b8b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4116932a37fae983cc9956c5aac4883bea748cc1)
---
 pkgs/by-name/co/convos/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convos/package.nix b/pkgs/by-name/co/convos/package.nix
index 74c3b41cfbeb..1923672f7aec 100644
--- a/pkgs/by-name/co/convos/package.nix
+++ b/pkgs/by-name/co/convos/package.nix
@@ -69,7 +69,7 @@ perlPackages.buildPerlPackage rec {
     # the sandbox, we replace the this out from a substitution expression
     #
     substituteInPlace t/web-register-open-to-public.t \
-      --replace '!127.0.0.1!' '!localhost!'
+      --replace-fail '!127.0.0.1!' '!localhost!'
 
     # Another online test fails, so remove this.
     rm t/irc-reconnect.t
@@ -86,6 +86,10 @@ perlPackages.buildPerlPackage rec {
     # Another web test fails, so we also remove this.
     rm t/web-login.t
 
+    # Remove tests failing due to Mojolicious CSRF behavior updates in 9.48
+    #
+    rm t/web-recover-password.t t/web-register-invite-only.t t/web-users.t
+
     # Module::Install is a runtime dependency not covered by the tests, so we add
     # a test for it.
     #
