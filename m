From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/upki: use v4 revocation mirror
Date: Tue, 27 Oct 2026 16:43:03 +0000
Message-ID: <579713.patch.55ced989e131@nixpkgs.nixlore.dev>
In-Reply-To: <579713@nixpkgs.nixlore.dev>
References: <579713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579713/commits/55ced989e131ba022753ef6155e393cb83bf6c42
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upki 1.0 there's been support for reading the v4 clubcard data
that has a specification for its encoding. Because there were extant
pre-1.0 clients using the same mirror, we left v3 clubcards at the root
and moved the v4 stuff under /revocation.

The nixpkgs module is configured with a v4 compatible package, but was
overriding the new default mirror url that had the /revocation suffix
for one that didn't, meaning upki fetch was pulling the older v3 data.

This commit switches the default URL to one that will produce the v4
data.
---
 nixos/modules/programs/upki.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
index 7c5c0bd777bc..1fbecfee0f7a 100644
--- a/nixos/modules/programs/upki.nix
+++ b/nixos/modules/programs/upki.nix
@@ -29,7 +29,7 @@ in
       example = lib.literalExpression ''
         {
           cache-dir = "/var/cache/upki";
-          revocation.fetch-url = "https://upki.rustls.dev/";
+          revocation.fetch-url = "https://upki.rustls.dev/revocation/";
         }
       '';
     };
@@ -42,7 +42,7 @@ in
 
     services.upki.settings = {
       cache-dir = lib.mkDefault "/var/cache/upki";
-      revocation.fetch-url = lib.mkDefault "https://upki.rustls.dev/";
+      revocation.fetch-url = lib.mkDefault "https://upki.rustls.dev/revocation/";
     };
 
     users.users.upki = {
