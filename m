From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-remote-build: permit non-integer speed factors
Date: Wed, 17 Jun 2026 19:39:17 +0000
Message-ID: <532764.patch.751e776f6c37@nixpkgs.nixlore.dev>
In-Reply-To: <532764@nixpkgs.nixlore.dev>
References: <532764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532764/commits/751e776f6c37f5aa1ba540e3d4f8caa39ff9ca0f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix doesn't require the speed factor for a remote builder to be an
integer, so NixOS shouldn't either.

See also NixOS/nix#16034, which is the corresponding pull request for
Nix's own documentation.
---
 nixos/modules/config/nix-remote-build.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index 630c0f096ec1..7bb5d9e295d8 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -159,12 +159,12 @@ in
                 '';
               };
               speedFactor = mkOption {
-                type = types.int;
+                type = types.numbers.nonnegative;
                 default = 1;
                 description = ''
-                  The relative speed of this builder. This is an arbitrary integer
-                  that indicates the speed of this builder, relative to other
-                  builders. Higher is faster.
+                  The relative speed of this builder. This is an arbitrary
+                  positive number that indicates the speed of this builder,
+                  relative to other builders. Higher is faster.
                 '';
               };
               mandatoryFeatures = mkOption {
