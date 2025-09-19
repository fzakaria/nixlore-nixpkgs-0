From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] normalizeHash: warn when a fake hash is assumed
Date: Fri, 19 Sep 2025 12:27:45 +0000
Message-ID: <444328.patch.bc0a437800ae@nixpkgs.nixlore.dev>
In-Reply-To: <444328@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328/commits/bc0a437800ae793ff4c368a9df10548794738c85
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replicates the behaviour of `fetchurl` for other fetchers too,
except it `warn`s instead of `trace`ing, which seems more appropriate.
---
 lib/fetchers.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index c09dbc799103..5bda392127f0 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -97,6 +97,7 @@ rec {
         head
         tail
         throwIf
+        warn
         ;
       inherit (lib.attrsets)
         attrsToList
@@ -132,7 +133,10 @@ rec {
         outputHashAlgo = if h.name == "hash" then null else h.name;
         outputHash =
           if h.value == "" then
-            fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}")
+            let
+              fakeHash = fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}");
+            in
+            warn "found empty ${h.name}, assuming '${fakeHash}'" fakeHash
           else
             h.value;
       });
