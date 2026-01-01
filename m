From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Thu, 01 Jan 2026 07:38:19 +0000
Message-ID: <470709.c3703374064@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3703374064
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People on matrix noticed that this managed to break at least 3 previously cached `goModules` on current `master`:
```
nix-build -A go-away.goModules --check
nix-build -A evcc.goModules --check
nix-build -A carapace.goModules --check
```
  Logs for `go-away.goModules`
```text
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zivpq4njrvh8kkwf0h08avzx6v9qzhzm-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in build-compress.sh build-wasm.sh docker-entrypoint.sh
build-compress.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
build-wasm.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
docker-entrypoint.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Compressed [embed/challenge/js-pow-sha256/static/load.mjs]: 3.152 KiB -> 999 B in 0.00 sec
Compressed [embed/challenge/js-pow-sha256/runtime/runtime.wasm]: 280.685 KiB -> 112.628 KiB in 0.01 sec
Compressed [embed/assets/static/anubis/style.css]: 1.764 KiB -> 577 B in 0.00 sec
go: inconsistent vendoring in /build/source:
        codeberg.org/gone/http-cel@v1.0.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        codeberg.org/meta/gzipped/v2@v2.0.0-20231111234332-aa70c3194756: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/alphadose/haxmap@v1.4.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/go-jose/go-jose/v4@v4.1.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/goccy/go-yaml@v1.17.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/google/cel-go@v0.25.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/itchyny/gojq@v0.12.17: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/pires/go-proxyproto@v0.8.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/prometheus/client_golang@v1.22.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/tetratelabs/wazero@v1.9.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/yl2chen/cidranger@v1.0.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/crypto@v0.37.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        cel.dev/expr@v0.23.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/antlr4-go/antlr/v4@v4.13.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/beorn7/perks@v1.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/cespare/xxhash/v2@v2.3.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/itchyny/timefmt-go@v0.1.6: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/kevinpollet/nego@v0.0.0-20211010160919-a65cd48cee43: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/munnerz/goautoneg@v0.0.0-20191010083416-a7dc8b61c822: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/prometheus/client_model@v0.6.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/prometheus/common@v0.63.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/prometheus/procfs@v0.16.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/stoewer/go-strcase@v1.3.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/exp@v0.0.0-20250408133849-7e4ce0ab07d0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/net@v0.39.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/sys@v0.32.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/text@v0.24.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        google.golang.org/genproto/googleapis/api@v0.0.0-20250422160041-2d3770c4ea7f: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        google.golang.org/genproto/googleapis/rpc@v0.0.0-20250422160041-2d3770c4ea7f: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        google.golang.org/protobuf@v1.36.6: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
```
---

Revert seems to fix it:

  diff
```diff
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index ea266422c6..30542b1d16 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -223,20 +223,19 @@
         GOTOOLCHAIN = "local";

         CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED;
-
-        GOFLAGS = toString (
-          GOFLAGS
-          ++
-            lib.warnIf (lib.any (lib.hasPrefix "-mod=") GOFLAGS)
-              "use `proxyVendor` to control Go module/vendor behavior instead of setting `-mod=` in GOFLAGS"
-              (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
-          ++
-            lib.warnIf (builtins.elem "-trimpath" GOFLAGS)
-              "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
-              (lib.optional (!finalAttrs.allowGoReference) "-trimpath")
-        );
       };

+      GOFLAGS =
+        GOFLAGS
+        ++
+          lib.warnIf (lib.any (lib.hasPrefix "-mod=") GOFLAGS)
+            "use `proxyVendor` to control Go module/vendor behavior instead of setting `-mod=` in GOFLAGS"
+            (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
+        ++
+          lib.warnIf (builtins.elem "-trimpath" GOFLAGS)
+            "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
+            (lib.optional (!finalAttrs.allowGoReference) "-trimpath");
+
       inherit enableParallelBuilding;

       # If not set to an explicit value, set the buildid empty for reproducibility.
```
  Logs for `go-away.goModules` with revert
```text
Running phase: unpackPhase
unpacking source archive /nix/store/zivpq4njrvh8kkwf0h08avzx6v9qzhzm-source
source root is source
Running phase: patchPhase
patching script interpreter paths in build-compress.sh build-wasm.sh docker-entrypoint.sh
build-compress.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/hpcm5scq59h34hk2wngs85s7gm5c75f0-bash-5.2p37/bin/bash"
build-wasm.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/hpcm5scq59h34hk2wngs85s7gm5c75f0-bash-5.2p37/bin/bash"
docker-entrypoint.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/hpcm5scq59h34hk2wngs85s7gm5c75f0-bash-5.2p37/bin/sh"
Running phase: configurePhase
Running phase: buildPhase
Compressed [embed/challenge/js-pow-sha256/runtime/runtime.wasm]: 280.685 KiB -> 112.628 KiB in 0.03 sec
Compressed [embed/challenge/js-pow-sha256/static/load.mjs]: 3.152 KiB -> 999 B in 0.00 sec
Compressed [embed/assets/static/anubis/style.css]: 1.764 KiB -> 577 B in 0.00 sec
go: downloading github.com/tetratelabs/wazero v1.9.0
go: downloading github.com/prometheus/client_golang v1.22.0
go: downloading github.com/goccy/go-yaml v1.17.1
go: downloading codeberg.org/gone/http-cel v1.0.0
go: downloading codeberg.org/meta/gzipped/v2 v2.0.0-20231111234332-aa70c3194756
go: downloading github.com/itchyny/gojq v0.12.17
go: downloading github.com/pires/go-proxyproto v0.8.0
go: downloading golang.org/x/crypto v0.37.0
go: downloading golang.org/x/net v0.39.0
go: downloading github.com/alphadose/haxmap v1.4.1
go: downloading github.com/go-jose/go-jose/v4 v4.1.0
go: downloading github.com/google/cel-go v0.25.0
go: downloading github.com/yl2chen/cidranger v1.0.2
go: downloading github.com/prometheus/client_model v0.6.2
go: downloading github.com/prometheus/common v0.63.0
go: downloading github.com/kevinpollet/nego v0.0.0-20211010160919-a65cd48cee43
go: downloading github.com/itchyny/timefmt-go v0.1.6
go: downloading golang.org/x/exp v0.0.0-20250408133849-7e4ce0ab07d0
go: downloading cel.dev/expr v0.23.1
go: downloading google.golang.org/genproto/googleapis/api v0.0.0-20250422160041-2d3770c4ea7f
go: downloading google.golang.org/protobuf v1.36.6
go: downloading github.com/beorn7/perks v1.0.1
go: downloading github.com/cespare/xxhash/v2 v2.3.0
go: downloading golang.org/x/sys v0.32.0
go: downloading github.com/stoewer/go-strcase v1.3.0
go: downloading golang.org/x/text v0.24.0
go: downloading github.com/antlr4-go/antlr/v4 v4.13.1
go: downloading github.com/munnerz/goautoneg v0.0.0-20191010083416-a7dc8b61c822
go: downloading google.golang.org/genproto/googleapis/rpc v0.0.0-20250422160041-2d3770c4ea7f
cmd/go-away/main.go
cmd/test-wasm-runtime/main.go
embed/embed.go
embed/challenge/js-pow-sha256/runtime/runtime.go
lib/challenge.go
lib/conditions.go
lib/http.go
lib/interface.go
lib/metrics.go
lib/rule.go
lib/state.go
lib/template.go
lib/action/block.go
lib/action/challenge.go
lib/action/code.go
lib/action/context.go
lib/action/deny.go
lib/action/drop.go
lib/action/none.go
lib/action/pass.go
lib/action/proxy.go
lib/action/register.go
lib/challenge/awaiter.go
lib/challenge/data.go
lib/challenge/helper.go
lib/challenge/key.go
lib/challenge/register.go
lib/challenge/script.go
lib/challenge/types.go
lib/challenge/cookie/cookie.go
lib/challenge/dnsbl/dnsbl.go
lib/challenge/http/http.go
lib/challenge/preload-link/preload-link.go
lib/challenge/refresh/refresh.go
lib/challenge/resource-load/resource-load.go
lib/challenge/wasm/registration.go
lib/challenge/wasm/runner.go
lib/challenge/wasm/utils.go
lib/challenge/wasm/interface/interface.go
lib/challenge/wasm/interface/interface_generic.go
lib/policy/challenge.go
lib/policy/network.go
lib/policy/policy.go
lib/policy/rule.go
lib/policy/state.go
lib/settings/backend.go
lib/settings/bind.go
lib/settings/settings.go
lib/settings/strings.go
utils/cache.go
utils/cookie.go
utils/decaymap.go
utils/dnsbl.go
utils/fingerprint.go
utils/http.go
utils/radb.go
utils/strings.go
utils/tagfetcher.go
utils/unix.go
utils/inline/hex.go
utils/inline/mime.go
go: downloading github.com/prometheus/procfs v0.16.1
buildPhase completed in 1 minutes 1 seconds
Running phase: installPhase
```
