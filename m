From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/knot-resolver: use structuredAttrs instead of passAsFile
Date: Mon, 14 Sep 2026 12:21:11 +0000
Message-ID: <563198.patch.c4ca8ba1e2d7@nixpkgs.nixlore.dev>
In-Reply-To: <563198@nixpkgs.nixlore.dev>
References: <563198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563198/commits/c4ca8ba1e2d7921be562587d387241e7eb672cd4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot-resolver.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
index 4aa8d47f110a..a794a0c9b716 100644
--- a/nixos/modules/services/networking/knot-resolver.nix
+++ b/nixos/modules/services/networking/knot-resolver.nix
@@ -16,11 +16,12 @@ let
     runCommandLocal "knot-resolver.yaml"
       {
         nativeBuildInputs = [ remarshal ];
+        strictDeps = true;
         value = builtins.toJSON cfg.settings;
-        passAsFile = [ "value" ];
+        __structuredAttrs = true;
       }
       ''
-        remarshal --from json --to yaml-1.1 "$valuePath" "$out"
+        printf "%s" "$value" | remarshal --from json --to yaml-1.1 > "$out"
         ${
           # We skip validation if the build platform cannot execute # the binary targeting the host platform.
           lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
