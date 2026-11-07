From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] lemmy-server: allow warnings
Date: Sat, 07 Nov 2026 17:48:34 +0000
Message-ID: <584605.patch.119125c16d97@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/119125c16d9740dca35732957fbe5259d5afd8b5
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember kids, don't -Werror in production.

(cherry picked from commit 87e2e48e4e3d3fc4057446c16a59af901e4c08bd)
---
 pkgs/servers/web-apps/lemmy/server.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
index c3cb5c6444e1..1b6028b4f37e 100644
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ b/pkgs/servers/web-apps/lemmy/server.nix
@@ -49,6 +49,9 @@ rustPlatform.buildRustPackage rec {
 
     PROTOC = "${protobuf}/bin/protoc";
     PROTOC_INCLUDE = "${protobuf}/include";
+
+    # #[deny(warnings)] trips on newer rustc
+    RUSTFLAGS = "--cap-lints warn";
   };
   nativeBuildInputs = [
     protobuf
