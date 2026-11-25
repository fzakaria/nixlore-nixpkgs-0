From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-broker: backport musl build fix
Date: Wed, 25 Nov 2026 10:56:10 +0000
Message-ID: <592985.patch.5da880147263@nixpkgs.nixlore.dev>
In-Reply-To: <592985@nixpkgs.nixlore.dev>
References: <592985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592985/commits/5da880147263113ed5c8253a0306305d0d9f1483
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports https://github.com/bus1/dbus-broker/commit/bde3440958114694a20dae6a2e95f1f99e917c2e
for https://github.com/bus1/dbus-broker/issues/428.

Assisted-by: Gemini 4 Neon
---
 pkgs/by-name/db/dbus-broker/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index 16df8701bf18..7e60674d5108 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -137,6 +137,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/bus1/dbus-broker/commit/aaa9fd6bbc2d5d7bfeca039f9c457b7f88a50dde.patch";
       hash = "sha256-f0p5oDw/6Wxe26fcqfKua766ylMg5NydywFM3MZYV8I=";
     })
+    (fetchpatch {
+      name = "musl-sockaddr-cast.patch";
+      url = "https://github.com/bus1/dbus-broker/commit/bde3440958114694a20dae6a2e95f1f99e917c2e.patch";
+      hash = "sha256-ajubfQXxaVUwiZsT+F6qKs43oDlGgbF4Ajp74BW1m00=";
+    })
   ];
 
   nativeBuildInputs = [
