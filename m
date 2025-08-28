From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] ci: explicitly define `programs.nixfmt.package`
Date: Thu, 28 Aug 2025 05:03:02 +0000
Message-ID: <437784.patch.cbb222390828@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/cbb222390828a56246a002f0b6ee8d6a4121225e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently treefmt-nix is still defaulting `programs.nixfmt.package` to
the `nixfmt-rfc-style` alias. This makes sense, as they do not know for
certain which revision of nixpkgs is in use.

We do know, however, so we can explicitly use the non-alias name.

(cherry picked from commit e981b17a9626bf52de0867a5c42067704e10ad5c)
---
 ci/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/default.nix b/ci/default.nix
index a38d2dae539e..6aa82cb716e5 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -62,7 +62,10 @@ let
 
         # This uses nixfmt underneath, the default formatter for Nix code.
         # See https://github.com/NixOS/nixfmt
-        programs.nixfmt.enable = true;
+        programs.nixfmt = {
+          enable = true;
+          package = pkgs.nixfmt;
+        };
 
         programs.yamlfmt = {
           enable = true;
