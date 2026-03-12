From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update all packages
Date: Thu, 12 Mar 2026 15:59:50 +0000
Message-ID: <498764.c4047929908@nixpkgs.nixlore.dev>
In-Reply-To: <498764@nixpkgs.nixlore.dev>
References: <498764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498764#issuecomment-4047929908
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s 1.35.2 fails to build locally for me

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/z2xjcdvjpycgyrvjb89izmghq2sm1a0p-k3s
source root is k3s
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
'manifests/ccm.yaml' -> './pkg/deploy/embed/ccm.yaml'
'manifests/coredns.yaml' -> './pkg/deploy/embed/coredns.yaml'
'manifests/local-storage.yaml' -> './pkg/deploy/embed/local-storage.yaml'
'manifests/metrics-server' -> './pkg/deploy/embed/metrics-server'
'manifests/metrics-server/metrics-server-service.yaml' -> './pkg/deploy/embed/metrics-server/metrics-server-service.yaml'
'manifests/metrics-server/aggregated-metrics-reader.yaml' -> './pkg/deploy/embed/metrics-server/aggregated-metrics-reader.yaml'
'manifests/metrics-server/auth-reader.yaml' -> './pkg/deploy/embed/metrics-server/auth-reader.yaml'
'manifests/metrics-server/metrics-server-deployment.yaml' -> './pkg/deploy/embed/metrics-server/metrics-server-deployment.yaml'
'manifests/metrics-server/metrics-apiservice.yaml' -> './pkg/deploy/embed/metrics-server/metrics-apiservice.yaml'
'manifests/metrics-server/auth-delegator.yaml' -> './pkg/deploy/embed/metrics-server/auth-delegator.yaml'
'manifests/metrics-server/resource-reader.yaml' -> './pkg/deploy/embed/metrics-server/resource-reader.yaml'
'manifests/rolebindings.yaml' -> './pkg/deploy/embed/rolebindings.yaml'
'manifests/runtimes.yaml' -> './pkg/deploy/embed/runtimes.yaml'
'manifests/traefik.yaml' -> './pkg/deploy/embed/traefik.yaml'
'/nix/store/zdkizryb1cwkjj5zclk8di4q6ad6d48c-traefik-39.0.201+up39.0.2.tgz' -> './pkg/static/embed/charts/traefik-39.0.201+up39.0.2.tgz'
'/nix/store/ydfyhawjar3iv9s5827bn45ahllifbkk-traefik-crd-39.0.201+up39.0.2.tgz' -> './pkg/static/embed/charts/traefik-crd-39.0.201+up39.0.2.tgz'
Building subPackage ./cmd/server
# github.com/k3s-io/k3s/cmd/server
panic: runtime error: slice bounds out of range [::4294818327] with length 93368854

goroutine 1 [running]:
cmd/internal/goobj.(*Reader).Relocs(0xc001877440, 0x0?)
        cmd/internal/goobj/objfile.go:808 +0x86
cmd/link/internal/loader.(*Loader).relocs(0xc0000e2008, 0xc001253700, 0x34fa)
        cmd/link/internal/loader/loader.go:1939 +0x6e
cmd/link/internal/loader.(*Loader).Relocs(0xc0000e2008?, 0x360ff3?)
        cmd/link/internal/loader/loader.go:1929 +0x6d
cmd/link/internal/ld.(*deadcodePass).flood(0xc0000f5688)
        cmd/link/internal/ld/deadcode.go:146 +0xc5
cmd/link/internal/ld.deadcode(0xc000190000)
        cmd/link/internal/ld/deadcode.go:474 +0xc5
cmd/link/internal/ld.Main(_, {0x20, 0x20, 0x1, 0x7, 0x10, 0x0, {0xc0000125d1, 0x1, 0x1}, ...})
        cmd/link/internal/ld/main.go:371 +0x1378
main.main()
        cmd/link/main.go:72 +0xddb
```
