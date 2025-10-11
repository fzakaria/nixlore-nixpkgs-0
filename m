From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bpg_proxmox: init at 0.84.1
Date: Sat, 11 Oct 2025 11:35:55 +0000
Message-ID: <447750.c3393226713@nixpkgs.nixlore.dev>
In-Reply-To: <447750@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750#issuecomment-3393226713
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i looked into adjusting the `default.nix` over the `basename`.

i felt like i didn't have the right info to distinguish which updater to pick...
```diff
diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index a861f464e45b..fd8622a26a8f 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -34,6 +34,8 @@ let
       provider-source-address ?
         lib.replaceStrings [ "https://registry" ".io/providers" ] [ "registry" ".io" ]
           homepage,
+      # when should we use the name without namespacing? not sure it can tell here
+      provider-name ? (if true then "" else "${owner}_") + lib.removePrefix "terraform-provider-" repo,
       ...
     }@attrs:
     assert lib.stringLength provider-source-address > 0;
@@ -75,7 +77,7 @@ let
       postInstall = ''
         dir=$out/libexec/terraform-providers/${provider-source-address}/${version}/''${GOOS}_''${GOARCH}
         mkdir -p "$dir"
-        mv $out/bin/* "$dir/terraform-provider-$(basename ${provider-source-address})_${version}"
+        mv $out/bin/* "$dir/terraform-provider-${provider-name}_${version}"
         rmdir $out/bin
       '';
 
@@ -83,8 +85,7 @@ let
       passthru = attrs // {
         inherit provider-source-address;
         updateScript = writeShellScript "update" ''
-          provider="$(basename ${provider-source-address})"
-          ./pkgs/applications/networking/cluster/terraform-providers/update-provider "$provider"
+          ./pkgs/applications/networking/cluster/terraform-providers/update-provider "${provider-name}"
         '';
       };
     }
```
... so as a result i now tried name-spacing them with their owner already.

for what it's worth, i think this did make the name for the `assert` provider more predictable, which was `_assert` but would hereby become `hashicorp_assert`.

they may need sorting again, which i deferred to simplify the diff for now for review.

i rebased the providers list on master as well now.

when things look good i can squash the commits.

i guess this makes for a breaking change tho - i haven't done warnings on the name changes so far.
