From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: disable test failing in sandbox with musl
Date: Wed, 27 Aug 2025 16:21:04 +0000
Message-ID: <437569.patch.79a730a532ec@nixpkgs.nixlore.dev>
In-Reply-To: <437569@nixpkgs.nixlore.dev>
References: <437569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437569/commits/79a730a532ec58f359f5c9d967817cb91f11265b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index fd84c71c0159..5f6f82af465a 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -429,6 +429,10 @@ let
               # Those are annoyingly flaky, but not enough to be marked as such upstream.
               "test-wasi"
             ]
+            ++ lib.optionals stdenv.hostPlatform.isMusl [
+              # Doesn't work in sandbox on x86_64.
+              "test-dns-set-default-order"
+            ]
             ++ lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [
               # These tests fail on x86_64-darwin (even without sandbox).
               # TODO: revisit at a later date.
