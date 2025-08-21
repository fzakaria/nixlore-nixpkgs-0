From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isa-l: (temporarily?) exclude i686-linux from platforms
Date: Thu, 21 Aug 2025 20:46:17 +0000
Message-ID: <435657.patch.6cd64be42d89@nixpkgs.nixlore.dev>
In-Reply-To: <435657@nixpkgs.nixlore.dev>
References: <435657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435657/commits/6cd64be42d89df20d51d9a3245bbc7d85e56b832
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like s390 and i386 _should_ be supported, but are broken in
practice. The patch Alpine Linux is using looks a little bit strange.
Since isa-l is often optional, I've decided not to investigate this
further. Dropping i686-linux from platforms already takes care of the
cases where it is optional.
---
 pkgs/by-name/is/isa-l/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index aef29746c6da..122d62c7e5d8 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
       # <instantiation>:4:26: error: unexpected token in argument list
       #  movk x7, p4_low_b1, lsl 16
       "aarch64-darwin"
+      # https://github.com/intel/isa-l/issues/188
+      "i686-linux"
     ];
   };
 })
