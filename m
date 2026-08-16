From: "Jameel Al-Aziz" <jameel@bastion.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery: allow local networking in the darwin sandbox
Date: Sun, 16 Aug 2026 06:58:02 +0000
Message-ID: <553236.patch.13244cd1664b@nixpkgs.nixlore.dev>
In-Reply-To: <553236@nixpkgs.nixlore.dev>
References: <553236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553236/commits/13244cd1664bf18fb456ef0a41fd41442de6403b
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The e2e remote template tests serve their fixtures from an httptest server on
loopback, which the darwin sandbox denies:

  panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind:
  operation not permitted

sandbox defaults to false on darwin, so default builds are unaffected and this
is inert there. It only matters when building with sandbox = true, where it is
currently the difference between the package building and failing.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/go/go-mockery/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index af01bb79e0a5..b772637d43e6 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -38,6 +38,10 @@ buildGoModule (finalAttrs: {
     gotestsum
   ];
 
+  # the e2e remote template tests serve fixtures from an httptest server on
+  # loopback, which the darwin sandbox blocks by default
+  __darwinAllowLocalNetworking = true;
+
   prePatch = ''
     # remove test.ci's dependency on lint since we don't need it and
     # it tries to use remote golangci-lint
