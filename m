From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.3.5 -> 4.3.6
Date: Tue, 16 Dec 2025 18:18:52 +0000
Message-ID: <471387.r3584404286@nixpkgs.nixlore.dev>
In-Reply-To: <471387@nixpkgs.nixlore.dev>
References: <471387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471387#pullrequestreview-3584404286
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The test image runs successfully on x86_64-linux (NixOS).

Command:
```bash
nixpkgsFlake=github:NixOS/nixpkgs/refs/pull/471387/head && nix run $nixpkgsFlake#singularity -L -- exec "$(nix build --no-link --print-out-paths -L $nixpkgsFlake#singularity.tests.image-hello-cowsay)" hello
```
Image run outputs:
```
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```
Singularity/test image build logs and image run outputs
<pre>
[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nixpkgsFlake=github:NixOS/nixpkgs/refs/pull/471387/head && nix run $nixpkgsFlake#singularity -L -- exec "$(nix build --no-link --print-out-paths -L $nixpkgsFlake#singularity.tests.image-hello-cowsay)" hello
source> structuredAttrs is enabled
source>
source> trying https://github.com/sylabs/singularity/archive/refs/tags/v4.3.6.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  5389k   0  5389k   0     0  1449k     0  --:--:--  0:00:03 --:--:--  1951k
source> unpacking source archive /build/download.tar.gz
singularity-ce> Running phase: unpackPhase
singularity-ce> unpacking source archive /nix/store/8bf7v42196m7pskl9wacvwyv5lka9hr5-source
singularity-ce> source root is source
singularity-ce> Running phase: patchPhase
singularity-ce> patching script interpreter paths in  makeit e2e scripts mlocal/scripts
singularity-ce> find: '': No such file or directory
singularity-ce> makeit/genmod.awk: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin/awk -f"
singularity-ce> makeit/install.sh: interpreter directive changed from "#!/bin/sh -" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh -"
singularity-ce> makeit/gengodep: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> e2e/verify/ocspresponder/standalone/add_cert_to_index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> e2e/verify/ocspcertificates/download_chain.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
singularity-ce> e2e/testdata/runscript.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/get-version: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/make-dist.sh: interpreter directive changed from "#!/bin/sh -" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh -"
singularity-ce> scripts/update-license-dependencies.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/test-sudo: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/e2e-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> Running phase: updateAutotoolsGnuConfigScriptsPhase
singularity-ce> Running phase: configurePhase
singularity-ce> Running phase: buildPhase
singularity-ce> go: downloading github.com/spf13/cobra v1.10.2
singularity-ce> go: downloading golang.org/x/sys v0.39.0
singularity-ce> go: downloading github.com/spf13/pflag v1.0.10
singularity-ce> go: downloading github.com/pkg/errors v0.9.1
singularity-ce> go: downloading gotest.tools/v3 v3.5.2
singularity-ce> go: downloading gotest.tools v2.2.0+incompatible
singularity-ce> go: downloading tags.cncf.io/container-device-interface/specs-go v1.0.0
singularity-ce> go: downloading github.com/google/uuid v1.6.0
singularity-ce> go: downloading github.com/opencontainers/cgroups v0.0.5
singularity-ce> go: downloading tags.cncf.io/container-device-interface v1.0.1
singularity-ce> go: downloading github.com/docker/docker v28.5.2+incompatible
singularity-ce> go: downloading github.com/google/go-containerregistry v0.20.6
singularity-ce> go: downloading github.com/sylabs/sif/v2 v2.22.0
singularity-ce> go: downloading github.com/Netflix/go-expect v0.0.0-20220104043353-73e0943537d2
singularity-ce> go: downloading github.com/adigunhammedolalekan/registry-auth v0.0.0-20200730122110-8cde180a3a60
singularity-ce> go: downloading github.com/buger/jsonparser v1.1.1
singularity-ce> go: downloading github.com/ccoveille/go-safecast v1.8.2
singularity-ce> go: downloading github.com/docker/distribution v2.8.3+incompatible
singularity-ce> go: downloading github.com/sirupsen/logrus v1.9.3
singularity-ce> go: downloading github.com/opencontainers/runtime-spec v1.2.1
singularity-ce> go: downloading github.com/sylabs/oci-tools v0.18.0
singularity-ce> go: downloading github.com/sigstore/cosign/v2 v2.6.1
singularity-ce> go: downloading github.com/blang/semver/v4 v4.0.0
singularity-ce> go: downloading github.com/blang/semver v3.5.1+incompatible
singularity-ce> go: downloading github.com/buger/goterm v1.0.4
singularity-ce> go: downloading github.com/docker/go-units v0.5.0
singularity-ce> go: downloading github.com/sylabs/scs-library-client v1.4.14
singularity-ce> go: downloading golang.org/x/text v0.32.0
singularity-ce> go: downloading gopkg.in/yaml.v3 v3.0.1
singularity-ce> go: downloading github.com/samber/lo v1.52.0
singularity-ce> go: downloading github.com/moby/buildkit v0.26.2
singularity-ce> go: downloading github.com/containerd/containerd/v2 v2.2.0
singularity-ce> go: downloading github.com/docker/cli v29.1.3+incompatible
singularity-ce> go: downloading github.com/gofrs/flock v0.13.0
singularity-ce> go: downloading golang.org/x/sync v0.19.0
singularity-ce> go: downloading golang.org/x/crypto v0.46.0
singularity-ce> go: downloading google.golang.org/grpc v1.77.0
singularity-ce> go: downloading github.com/cyphar/filepath-securejoin v0.6.0
singularity-ce> go: downloading github.com/go-log/log v0.2.0
singularity-ce> go: downloading github.com/sylabs/scs-build-client v0.9.20
singularity-ce> go: downloading github.com/containerd/continuity v0.4.5
singularity-ce> go: downloading github.com/containerd/go-runc v1.1.0
singularity-ce> go: downloading github.com/containerd/platforms v1.0.0-rc.2
singularity-ce> go: downloading github.com/coreos/go-systemd/v22 v22.6.0
singularity-ce> go: downloading github.com/moby/sys/user v0.4.0
singularity-ce> go: downloading github.com/sylabs/scs-key-client v0.7.9
singularity-ce> go: downloading github.com/opencontainers/image-spec v1.1.1
singularity-ce> go: downloading go.etcd.io/bbolt v1.4.3
singularity-ce> go: downloading github.com/opencontainers/runc v1.3.3
singularity-ce> go: downloading github.com/pelletier/go-toml/v2 v2.2.4
singularity-ce> go: downloading github.com/pelletier/go-toml v1.9.5
singularity-ce> go: downloading golang.org/x/term v0.38.0
singularity-ce> go: downloading github.com/vbauerster/mpb/v8 v8.11.2
singularity-ce> go: downloading github.com/sylabs/json-resp v0.9.5
singularity-ce> go: downloading github.com/sigstore/sigstore v1.9.6-0.20250729224751-181c5d3339b3
singularity-ce> go: downloading github.com/sebdah/goldie/v2 v2.8.0
singularity-ce> go: downloading github.com/apex/log v1.9.0
singularity-ce> go: downloading github.com/containers/image/v5 v5.36.2
singularity-ce> go: downloading github.com/opencontainers/umoci v0.6.0
singularity-ce> go: downloading github.com/sylabs/squashfs v1.0.4
singularity-ce> go: downloading github.com/gosimple/slug v1.15.0
singularity-ce> go: downloading github.com/moby/profiles/seccomp v0.1.0
singularity-ce> go: downloading github.com/ProtonMail/go-crypto v1.3.0
singularity-ce> go: downloading github.com/containernetworking/plugins v1.9.0
singularity-ce> go: downloading mvdan.cc/sh/v3 v3.12.0
singularity-ce> go: downloading github.com/moby/term v0.5.2
singularity-ce> go: downloading github.com/seccomp/libseccomp-golang v0.11.1
singularity-ce> go: downloading github.com/opencontainers/selinux v1.13.1
singularity-ce> go: downloading github.com/opencontainers/runtime-tools v0.9.1-0.20250523060157-0ea5ed0382a2
singularity-ce> go: downloading github.com/astromechza/etcpwdparse v0.0.0-20170319193008-f0e5f0779716
singularity-ce> go: downloading github.com/containernetworking/cni v1.3.0
singularity-ce> go: downloading github.com/moby/go-archive v0.1.0
singularity-ce> go: downloading github.com/moby/sys/sequential v0.6.0
singularity-ce> go: downloading github.com/moby/sys/userns v0.1.0
singularity-ce> go: downloading github.com/fatih/color v1.18.0
singularity-ce> go: downloading github.com/shopspring/decimal v1.4.0
singularity-ce> go: downloading github.com/inconshreveable/mousetrap v1.1.0
singularity-ce> go: downloading github.com/cpuguy83/go-md2man/v2 v2.0.7
singularity-ce> go: downloading go.yaml.in/yaml/v3 v3.0.4
singularity-ce> go: downloading github.com/google/go-cmp v0.7.0
singularity-ce> go: downloading golang.org/x/mod v0.30.0
singularity-ce> go: downloading github.com/moby/sys/mountinfo v0.7.2
singularity-ce> go: downloading github.com/creack/pty v1.1.24
singularity-ce> go: downloading gopkg.in/yaml.v2 v2.4.0
singularity-ce> go: downloading github.com/distribution/reference v0.6.0
singularity-ce> go: downloading github.com/docker/go-metrics v0.0.1
singularity-ce> go: downloading github.com/docker/libtrust v0.0.0-20160708172513-aabc10ec26b7
singularity-ce> go: downloading github.com/garyburd/redigo v0.0.0-20150301180006-535138d7bcd7
singularity-ce> go: downloading github.com/gorilla/handlers v1.5.1
singularity-ce> go: downloading github.com/gorilla/mux v1.8.1
singularity-ce> go: downloading github.com/opencontainers/go-digest v1.0.0
singularity-ce> go: downloading github.com/Microsoft/go-winio v0.6.2
singularity-ce> go: downloading github.com/containerd/errdefs v1.0.0
singularity-ce> go: downloading github.com/containerd/errdefs/pkg v0.3.0
singularity-ce> go: downloading github.com/docker/go-connections v0.5.0
singularity-ce> go: downloading go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp v0.62.0
singularity-ce> go: downloading go.opentelemetry.io/otel/trace v1.38.0
singularity-ce> go: downloading github.com/cyberphone/json-canonicalization v0.0.0-20241213102144-19d51d7fe467
singularity-ce> go: downloading github.com/digitorus/timestamp v0.0.0-20231217203849-220c5c2851b7
singularity-ce> go: downloading go.opentelemetry.io/otel v1.38.0
singularity-ce> go: downloading github.com/go-openapi/runtime v0.28.0
singularity-ce> go: downloading github.com/go-openapi/strfmt v0.23.0
singularity-ce> go: downloading github.com/go-openapi/swag v0.24.1
singularity-ce> go: downloading github.com/google/certificate-transparency-go v1.3.2
singularity-ce> go: downloading github.com/in-toto/in-toto-golang v0.9.0
singularity-ce> go: downloading github.com/nozzle/throttler v0.0.0-20180817012639-2ea982251481
singularity-ce> go: downloading github.com/secure-systems-lab/go-securesystemslib v0.9.1
singularity-ce> go: downloading github.com/sigstore/protobuf-specs v0.5.0
singularity-ce> go: downloading github.com/sigstore/rekor v1.4.2
singularity-ce> go: downloading github.com/sigstore/sigstore-go v1.1.3
singularity-ce> go: downloading github.com/transparency-dev/merkle v0.0.2
singularity-ce> go: downloading github.com/sigstore/timestamp-authority v1.2.9
singularity-ce> go: downloading github.com/mitchellh/go-homedir v1.1.0
singularity-ce> go: downloading github.com/golang/protobuf v1.5.4
singularity-ce> go: downloading github.com/planetscale/vtprotobuf v0.6.1-0.20240319094008-0393e58bdf10
singularity-ce> go: downloading google.golang.org/genproto/googleapis/rpc v0.0.0-20251022142026-3a174f9686a8
singularity-ce> go: downloading google.golang.org/protobuf v1.36.10
singularity-ce> go: downloading google.golang.org/genproto v0.0.0-20250811230008-5f3141c8851a
singularity-ce> go: downloading github.com/containerd/containerd/api v1.10.0
singularity-ce> go: downloading github.com/tonistiigi/fsutil v0.0.0-20250605211040-586307ad452f
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlptrace v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc v0.61.0
singularity-ce> go: downloading go.opentelemetry.io/otel/sdk v1.38.0
singularity-ce> go: downloading github.com/mitchellh/hashstructure/v2 v2.0.2
singularity-ce> go: downloading github.com/moby/docker-image-spec v1.3.1
singularity-ce> go: downloading golang.org/x/net v0.47.0
singularity-ce> go: downloading github.com/containerd/console v1.0.5
singularity-ce> go: downloading github.com/morikuni/aec v1.0.0
singularity-ce> go: downloading github.com/tonistiigi/go-csvvalue v0.0.0-20240814133006-030d3b2625d0
singularity-ce> go: downloading github.com/tonistiigi/units v0.0.0-20180711220420-6950e57a87ea
singularity-ce> go: downloading github.com/tonistiigi/vt100 v0.0.0-20240514184818-90bafcd6abab
singularity-ce> go: downloading golang.org/x/time v0.14.0
singularity-ce> go: downloading github.com/hashicorp/go-cleanhttp v0.5.2
singularity-ce> go: downloading github.com/containerd/log v0.1.0
singularity-ce> go: downloading github.com/containerd/typeurl/v2 v2.2.3
singularity-ce> go: downloading github.com/gorilla/websocket v1.5.4-0.20250319132907-e064f32e3674
singularity-ce> go: downloading github.com/Microsoft/hcsshim v0.14.0-rc.1
singularity-ce> go: downloading github.com/klauspost/compress v1.18.1
singularity-ce> go: downloading github.com/moby/locker v1.0.1
singularity-ce> go: downloading github.com/containerd/accelerated-container-image v1.3.0
singularity-ce> go: downloading github.com/containerd/nydus-snapshotter v0.15.4
singularity-ce> go: downloading go.opentelemetry.io/proto/otlp v1.7.1
singularity-ce> go: downloading github.com/prometheus/procfs v0.16.1
singularity-ce> go: downloading github.com/moby/sys/signal v0.7.1
singularity-ce> go: downloading github.com/tonistiigi/go-archvariant v1.0.0
singularity-ce> go: downloading github.com/containerd/go-cni v1.1.13
singularity-ce> go: downloading github.com/vishvananda/netlink v1.3.1
singularity-ce> go: downloading github.com/cilium/ebpf v0.17.3
singularity-ce> go: downloading github.com/godbus/dbus/v5 v5.1.0
singularity-ce> go: downloading github.com/containerd/stargz-snapshotter/estargz v0.17.0
singularity-ce> go: downloading github.com/acarl005/stripansi v0.0.0-20180116102854-5a71ef0e047d
singularity-ce> go: downloading github.com/mattn/go-runewidth v0.0.19
singularity-ce> go: downloading github.com/VividCortex/ewma v1.2.0
singularity-ce> go: downloading github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2
singularity-ce> go: downloading github.com/sergi/go-diff v1.4.0
singularity-ce> go: downloading github.com/gosimple/unidecode v1.0.1
singularity-ce> go: downloading github.com/AdaLogics/go-fuzz-headers v0.0.0-20240806141605-e8a1dd7889d6
singularity-ce> go: downloading github.com/rootless-containers/proto/go-proto v0.0.0-20230421021042-4cd87ebadd67
singularity-ce> go: downloading github.com/vbatts/go-mtree v0.6.1-0.20250911112631-8307d76bc1b9
singularity-ce> go: downloading github.com/insomniacslk/dhcp v0.0.0-20240829085014-a3a4c1f04475
singularity-ce> go: downloading github.com/alexflint/go-filemutex v1.3.0
singularity-ce> go: downloading github.com/coreos/go-iptables v0.8.0
singularity-ce> go: downloading github.com/mattn/go-shellwords v1.0.12
singularity-ce> go: downloading sigs.k8s.io/knftables v0.0.18
singularity-ce> go: downloading cyphar.com/go-pathrs v0.2.1
singularity-ce> go: downloading github.com/fsnotify/fsnotify v1.9.0
singularity-ce> go: downloading sigs.k8s.io/yaml v1.6.0
singularity-ce> go: downloading github.com/letsencrypt/boulder v0.0.0-20240620165639-de9c06129bec
singularity-ce> go: downloading github.com/hashicorp/go-multierror v1.1.1
singularity-ce> go: downloading github.com/xeipuuv/gojsonschema v1.2.0
singularity-ce> go: downloading github.com/moby/patternmatcher v0.6.0
singularity-ce> go: downloading github.com/mattn/go-colorable v0.1.14
singularity-ce> go: downloading github.com/mattn/go-isatty v0.0.20
singularity-ce> go: downloading github.com/russross/blackfriday/v2 v2.1.0
singularity-ce> go: downloading github.com/prometheus/client_golang v1.23.2
singularity-ce> go: downloading github.com/felixge/httpsnoop v1.0.4
singularity-ce> go: downloading go.opentelemetry.io/otel/metric v1.38.0
singularity-ce> go: downloading github.com/digitorus/pkcs7 v0.0.0-20230818184609-3a137a874352
singularity-ce> go: downloading github.com/go-openapi/errors v0.22.2
singularity-ce> go: downloading github.com/asaskevich/govalidator v0.0.0-20230301143203-a9d515a09cc2
singularity-ce> go: downloading github.com/mitchellh/mapstructure v1.5.1-0.20231216201459-8508981c8b6c
singularity-ce> go: downloading github.com/oklog/ulid v1.3.1
singularity-ce> go: downloading go.mongodb.org/mongo-driver v1.14.0
singularity-ce> go: downloading github.com/go-openapi/swag/cmdutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/conv v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/fileutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/jsonname v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/loading v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/jsonutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/mangling v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/netutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/stringutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/typeutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/yamlutils v0.24.0
singularity-ce> go: downloading github.com/shibumi/go-pathspec v1.3.0
singularity-ce> go: downloading google.golang.org/genproto/googleapis/api v0.0.0-20251022142026-3a174f9686a8
singularity-ce> go: downloading golang.org/x/exp v0.0.0-20250911091902-df9299821621
singularity-ce> go: downloading github.com/go-openapi/validate v0.24.0
singularity-ce> go: downloading github.com/spf13/viper v1.20.1
singularity-ce> go: downloading github.com/in-toto/attestation v1.1.2
singularity-ce> go: downloading github.com/theupdateframework/go-tuf/v2 v2.2.0
singularity-ce> go: downloading github.com/theupdateframework/go-tuf v0.7.0
singularity-ce> go: downloading github.com/sigstore/rekor-tiles v0.1.11
singularity-ce> go: downloading github.com/google/shlex v0.0.0-20191202100458-e7afc7fbc510
singularity-ce> go: downloading go.opentelemetry.io/contrib/instrumentation/net/http/httptrace/otelhttptrace v0.61.0
singularity-ce> go: downloading github.com/containerd/ttrpc v1.2.7
singularity-ce> go: downloading github.com/tonistiigi/dchapes-mode v0.0.0-20250318174251-73d941a28323
singularity-ce> go: downloading github.com/docker/docker-credential-helpers v0.9.3
singularity-ce> go: downloading github.com/gogo/protobuf v1.3.2
singularity-ce> go: downloading github.com/armon/circbuf v0.0.0-20190214190532-5111143e8da2
singularity-ce> go: downloading github.com/cespare/xxhash/v2 v2.3.0
singularity-ce> go: downloading github.com/grpc-ecosystem/grpc-gateway/v2 v2.27.2
singularity-ce> go: downloading github.com/sasha-s/go-deadlock v0.3.5
singularity-ce> go: downloading github.com/package-url/packageurl-go v0.1.1
singularity-ce> go: downloading github.com/spdx/tools-golang v0.5.5
singularity-ce> go: downloading github.com/moby/policy-helpers v0.0.0-20251105011237-bcaa71c99f14
singularity-ce> go: downloading github.com/moby/sys/reexec v0.1.0
singularity-ce> go: downloading github.com/containerd/fifo v1.1.0
singularity-ce> go: downloading github.com/vishvananda/netns v0.0.5
singularity-ce> go: downloading github.com/dustin/go-humanize v1.0.1
singularity-ce> go: downloading github.com/vbatts/tar-split v0.12.2
singularity-ce> go: downloading github.com/clipperhouse/uax29/v2 v2.3.0
singularity-ce> go: downloading github.com/klauspost/pgzip v1.2.6
singularity-ce> go: downloading github.com/containers/storage v1.59.1
singularity-ce> go: downloading github.com/cloudflare/circl v1.6.1
singularity-ce> go: downloading github.com/safchain/ethtool v0.6.2
singularity-ce> go: downloading github.com/networkplumbing/go-nft v0.4.0
singularity-ce> go: downloading github.com/u-root/uio v0.0.0-20240224005618-d2acac8f3701
singularity-ce> go: downloading github.com/mdlayher/packet v1.1.2
singularity-ce> go: downloading github.com/moby/sys/capability v0.4.0
singularity-ce> go: downloading github.com/Azure/go-ansiterm v0.0.0-20250102033503-faa5f7b0171c
singularity-ce> go: downloading go.yaml.in/yaml/v2 v2.4.2
singularity-ce> go: downloading github.com/moby/sys/atomicwriter v0.1.0
singularity-ce> go: downloading github.com/hashicorp/errwrap v1.1.0
singularity-ce> go: downloading github.com/xeipuuv/gojsonreference v0.0.0-20180127040603-bd5ef7bd5415
singularity-ce> go: downloading github.com/titanous/rocacheck v0.0.0-20171023193734-afe73141d399
singularity-ce> go: downloading github.com/go-logr/logr v1.4.3
singularity-ce> go: downloading github.com/prometheus/client_model v0.6.2
singularity-ce> go: downloading github.com/prometheus/common v0.66.1
singularity-ce> go: downloading github.com/beorn7/perks v1.0.1
singularity-ce> go: downloading github.com/mailru/easyjson v0.9.0
singularity-ce> go: downloading github.com/opentracing/opentracing-go v1.2.0
singularity-ce> go: downloading github.com/go-chi/chi/v5 v5.2.3
singularity-ce> go: downloading go.uber.org/zap v1.27.0
singularity-ce> go: downloading github.com/jedisct1/go-minisign v0.0.0-20230811132847-661be99b8267
singularity-ce> go: downloading github.com/go-viper/mapstructure/v2 v2.4.0
singularity-ce> go: downloading github.com/sagikazarmark/locafero v0.7.0
singularity-ce> go: downloading github.com/spf13/afero v1.12.0
singularity-ce> go: downloading github.com/spf13/cast v1.7.1
singularity-ce> go: downloading github.com/go-openapi/analysis v0.23.0
singularity-ce> go: downloading github.com/go-openapi/jsonpointer v0.21.0
singularity-ce> go: downloading github.com/go-openapi/loads v0.22.0
singularity-ce> go: downloading github.com/go-openapi/spec v0.21.0
singularity-ce> go: downloading github.com/syndtr/goleveldb v1.0.1-0.20220721030215-126854af5e6d
singularity-ce> go: downloading github.com/cenkalti/backoff/v5 v5.0.3
singularity-ce> go: downloading github.com/transparency-dev/formats v0.0.0-20250421220931-bb8ad4d07c26
singularity-ce> go: downloading github.com/agext/levenshtein v1.2.3
singularity-ce> go: downloading github.com/go-logr/stdr v1.2.2
singularity-ce> go: downloading go.opentelemetry.io/auto/sdk v1.2.1
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetricgrpc v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetrichttp v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/sdk/metric v1.38.0
singularity-ce> go: downloading go.opencensus.io v0.24.0
singularity-ce> go: downloading github.com/petermattis/goid v0.0.0-20240813172612-4fcff4a6cae7
singularity-ce> go: downloading github.com/hiddeco/sshsig v0.2.0
singularity-ce> go: downloading github.com/hashicorp/go-immutable-radix/v2 v2.1.0
singularity-ce> go: downloading github.com/hashicorp/golang-lru/v2 v2.0.7
singularity-ce> go: downloading github.com/pierrec/lz4/v4 v4.1.21
singularity-ce> go: downloading github.com/therootcompany/xz v1.0.1
singularity-ce> go: downloading github.com/ulikunitz/xz v0.5.14
singularity-ce> go: downloading github.com/clipperhouse/stringish v0.1.1
singularity-ce> go: downloading github.com/josharian/native v1.1.0
singularity-ce> go: downloading github.com/mdlayher/socket v0.5.1
singularity-ce> go: downloading github.com/xeipuuv/gojsonpointer v0.0.0-20190905194746-02993c407bfb
singularity-ce> go: downloading github.com/go-jose/go-jose/v4 v4.1.3
singularity-ce> go: downloading github.com/munnerz/goautoneg v0.0.0-20191010083416-a7dc8b61c822
singularity-ce> go: downloading github.com/hashicorp/go-retryablehttp v0.7.8
singularity-ce> go: downloading github.com/coreos/go-oidc/v3 v3.14.1
singularity-ce> go: downloading github.com/segmentio/ksuid v1.0.4
singularity-ce> go: downloading github.com/skratchdot/open-golang v0.0.0-20200116055534-eef842397966
singularity-ce> go: downloading golang.org/x/oauth2 v0.32.0
singularity-ce> go: downloading github.com/josharian/intern v1.0.0
singularity-ce> go: downloading github.com/sassoftware/relic v7.2.1+incompatible
singularity-ce> go: downloading github.com/sourcegraph/conc v0.3.0
singularity-ce> go: downloading go.uber.org/multierr v1.11.0
singularity-ce> go: downloading github.com/subosito/gotenv v1.6.0
singularity-ce> go: downloading github.com/transparency-dev/tessera v1.0.0-rc3
singularity-ce> go: downloading github.com/go-openapi/jsonreference v0.21.0
singularity-ce> go: downloading github.com/containerd/cgroups/v3 v3.1.0
singularity-ce> go: downloading github.com/anchore/go-struct-converter v0.0.0-20221118182256-c68fdcfa2092
singularity-ce> go: downloading github.com/moby/sys/mount v0.3.4
singularity-ce> go: downloading github.com/golang/groupcache v0.0.0-20241129210726-2c02b8208cf8
singularity-ce> go: downloading github.com/golang/snappy v0.0.4
singularity-ce> go: downloading k8s.io/klog/v2 v2.130.1
singularity-ce> go: downloading cloud.google.com/go/spanner v1.84.1
singularity-ce> go: downloading cloud.google.com/go v0.121.6
singularity-ce> go: downloading cloud.google.com/go/storage v1.56.1
singularity-ce> go: downloading google.golang.org/api v0.248.0
singularity-ce> go: downloading cloud.google.com/go/iam v1.5.2
singularity-ce> go: downloading cloud.google.com/go/longrunning v0.6.7
singularity-ce> go: downloading github.com/googleapis/gax-go/v2 v2.15.0
singularity-ce> go: downloading cloud.google.com/go/monitoring v1.24.2
singularity-ce> go: downloading github.com/GoogleCloudPlatform/grpc-gcp-go/grpcgcp v1.5.3
singularity-ce> go: downloading go.opentelemetry.io/contrib/detectors/gcp v1.38.0
singularity-ce> go: downloading cloud.google.com/go/auth v0.16.5
singularity-ce> go: downloading cloud.google.com/go/compute/metadata v0.9.0
singularity-ce> go: downloading github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/metric v0.53.0
singularity-ce> go: downloading cloud.google.com/go/auth/oauth2adapt v0.2.8
singularity-ce> go: downloading github.com/GoogleCloudPlatform/opentelemetry-operations-go/detectors/gcp v1.30.0
singularity-ce> go: downloading github.com/googleapis/enterprise-certificate-proxy v0.3.6
singularity-ce> go: downloading github.com/GoogleCloudPlatform/opentelemetry-operations-go/internal/resourcemapping v0.53.0
singularity-ce> go: downloading github.com/google/s2a-go v0.1.9
singularity-ce> go: downloading github.com/envoyproxy/go-control-plane/envoy v1.35.0
singularity-ce> go: downloading github.com/spiffe/go-spiffe/v2 v2.6.0
singularity-ce> go: downloading github.com/cncf/xds/go v0.0.0-20251022180443-0feb69152e9f
singularity-ce> go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
singularity-ce> go: downloading cel.dev/expr v0.24.0
singularity-ce> buildPhase completed in 54 seconds
singularity-ce> Running phase: installPhase
singularity-ce> Using versionCheckHook
singularity-ce> Running phase: unpackPhase
singularity-ce> unpacking source archive /nix/store/8bf7v42196m7pskl9wacvwyv5lka9hr5-source
singularity-ce> source root is source
singularity-ce> Running phase: patchPhase
singularity-ce> patching script interpreter paths in ./mconfig makeit e2e scripts mlocal/scripts
singularity-ce> ./mconfig: interpreter directive changed from "#!/bin/sh -" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh -"
singularity-ce> makeit/install.sh: interpreter directive changed from "#!/bin/sh -" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh -"
singularity-ce> makeit/genmod.awk: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin/awk -f"
singularity-ce> makeit/gengodep: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> e2e/verify/ocspcertificates/download_chain.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
singularity-ce> e2e/verify/ocspresponder/standalone/add_cert_to_index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> e2e/testdata/runscript.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/get-version: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/e2e-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/update-license-dependencies.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/make-dist.sh: interpreter directive changed from "#!/bin/sh -" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh -"
singularity-ce> scripts/test-sudo: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> Running phase: updateAutotoolsGnuConfigScriptsPhase
singularity-ce> Running phase: configurePhase
singularity-ce> Configuring for project `singularity-ce' with languages: C, Golang
singularity-ce> => running pre-basechecks project specific checks ...
singularity-ce> => running base system checks ...
singularity-ce>  checking: host C compiler... cc
singularity-ce>  checking: host C++ compiler... c++
singularity-ce>  checking: host Go compiler (at least version 1.24)... /nix/store/0a3dyfq09dnkw28ap2i450wjimvdmv6s-go-1.25.4/bin/go
singularity-ce>  checking: host C compiler option -Wall... yes
singularity-ce>  checking: host C compiler option -Werror... yes
singularity-ce>  checking: host C compiler option -Wfatal-errors... yes
singularity-ce>  checking: host C compiler option -Wno-unknown-warning-option... yes
singularity-ce>  checking: host C compiler option -Wstrict-prototypes... yes
singularity-ce>  checking: host C compiler option -Wpointer-arith... yes
singularity-ce>  checking: host C compiler option -Wbad-function-cast... yes
singularity-ce>  checking: host C compiler option -Woverlength-strings... yes
singularity-ce>  checking: host C compiler option -Wframe-larger-than=2047... yes
singularity-ce>  checking: host C compiler option -Wno-sign-compare... yes
singularity-ce>  checking: host C compiler option -Wclobbered... yes
singularity-ce>  checking: host C compiler option -Wempty-body... yes
singularity-ce>  checking: host C compiler option -Wmissing-parameter-type... yes
singularity-ce>  checking: host C compiler option -Wtype-limits... yes
singularity-ce>  checking: host C compiler option -Wunused-parameter... yes
singularity-ce>  checking: host C compiler option -Wunused-but-set-parameter... yes
singularity-ce>  checking: host C compiler option -Wno-discarded-qualifiers... yes
singularity-ce>  checking: host C compiler option -Wno-incompatible-pointer-types... yes
singularity-ce>  checking: host C compiler option -pipe... yes
singularity-ce>  checking: host C compiler option -fmessage-length=0... yes
singularity-ce>  checking: host C compiler option -fPIC... yes
singularity-ce>  checking: host `ar' path... ar
singularity-ce>  checking: host `ld' path... ld
singularity-ce>  checking: host `ranlib' path... ranlib
singularity-ce>  checking: host `objcopy' path... objcopy
singularity-ce>  checking: target C compiler... cc
singularity-ce>  checking: target C++ compiler... c++
singularity-ce>  checking: target `ar' path... ar
singularity-ce>  checking: target `ld' path... ld
singularity-ce>  checking: target `ranlib' path... ranlib
singularity-ce>  checking: target `objcopy' path... objcopy
singularity-ce>  checking: host compiles static binaries... no
singularity-ce>  checking: target compiles static binaries... no
singularity-ce>  checking: host os type... unix
singularity-ce>  checking: host architecture... x86_64
singularity-ce>  checking: target architecture... x86_64
singularity-ce>  checking: host architecture word size... 64
singularity-ce>  checking: target architecture word size... 64
singularity-ce>  checking: project version... 4.3.6
singularity-ce>  checking: project short version... 4.3.6
singularity-ce> => running post-basechecks project specific checks ...
singularity-ce>  checking: namespace: CLONE_NEWPID... yes
singularity-ce>  checking: namespace: CLONE_FS... yes
singularity-ce>  checking: namespace: CLONE_NEWNS... yes
singularity-ce>  checking: namespace: CLONE_NEWUSER... yes
singularity-ce>  checking: namespace: CLONE_NEWIPC... yes
singularity-ce>  checking: namespace: CLONE_NEWNET... yes
singularity-ce>  checking: namespace: CLONE_NEWUTS... yes
singularity-ce>  checking: namespace: CLONE_NEWCGROUP... yes
singularity-ce>  checking: feature: NO_NEW_PRIVS... yes
singularity-ce>  checking: feature: MS_SLAVE... yes
singularity-ce>  checking: feature: MS_REC... yes
singularity-ce>  checking: feature: MS_PRIVATE... yes
singularity-ce>  checking: user capabilities... yes
singularity-ce>  checking: header linux/securebits.h... yes
singularity-ce>  checking: header linux/capability.h... yes
singularity-ce>  checking: libseccomp+headers... yes
singularity-ce>
singularity-ce> Finding paths to external executables.
singularity-ce> These paths are written into singularity.conf and can be overridden there.
singularity-ce>
singularity-ce>  checking: cryptsetup... no
singularity-ce>
singularity-ce> unable to find the cryptsetup program, is the package cryptsetup-bin installed?
singularity-ce>
singularity-ce>  checking: go... yes (/nix/store/0a3dyfq09dnkw28ap2i450wjimvdmv6s-go-1.25.4/bin/go)
singularity-ce>  checking: ldconfig... yes (/nix/store/q6wgv06q39bfhx2xl8ysc05wi6m2zdss-glibc-2.40-66-bin/bin/ldconfig)
singularity-ce>  checking: mksquashfs... no
singularity-ce>  checking: nvidia-container-cli... no
singularity-ce>  checking: unsquashfs... no
singularity-ce>
singularity-ce> => generating fragments ...
singularity-ce> => building Makefile ...
singularity-ce> => generating singularity-ce.spec ...
singularity-ce> => project singularity-ce setup with :
singularity-ce>     - host arch: x86_64
singularity-ce>     - host wordsize: 64-bit
singularity-ce>     - host C compiler: cc
singularity-ce>     - host Go compiler: /nix/store/0a3dyfq09dnkw28ap2i450wjimvdmv6s-go-1.25.4/bin/go
singularity-ce>     - host system: unix
singularity-ce>       ---
singularity-ce>     - target arch: x86_64
singularity-ce>     - target wordsize: 64-bit
singularity-ce>     - target C compiler: cc
singularity-ce>       ---
singularity-ce>     - config profile: release
singularity-ce>       ---
singularity-ce>     - SUID install: no
singularity-ce>     - Network plugins: yes
singularity-ce>     - seccomp support: yes
singularity-ce>     - libsubid support: no
singularity-ce>     - Build squashfuse: no
singularity-ce>       ---
singularity-ce>     - verbose: no
singularity-ce>       ---
singularity-ce>     - cryptsetup:
singularity-ce>       ---
singularity-ce>     - version: 4.3.6
singularity-ce> => /build/source/builddir/Makefile ready, try:
singularity-ce>    $ cd /build/source/builddir
singularity-ce>    $ make
singularity-ce> Running phase: buildPhase
singularity-ce> make: Entering directory '/build/source/builddir'
singularity-ce>  GEN GO DEP /build/source/builddir/singularity.d
singularity-ce>  GEN GO DEP /build/source/builddir/starter.d
singularity-ce>  GEN GO DEP /build/source/builddir/singularity-buildkitd.d
singularity-ce>  GEN /build/source/scripts/go-generate
singularity-ce>  GO /build/source/builddir/singularity
singularity-ce>     [+] GO_TAGS "sylog singularity_engine fakeroot_engine apparmor selinux seccomp"
singularity-ce>  GEN /build/source/builddir/bash-completion/completions/singularity
singularity-ce> WARNING: Could not lookup the current user's information: user: unknown userid 30001
singularity-ce>  GEN /build/source/builddir/singularity.conf from /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/singularity.conf
singularity-ce>  MAN /build/source/builddir/nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/share/man/man1
singularity-ce> mkdir -p /build/source/builddir/nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/share/man/man1
singularity-ce> WARNING: Could not lookup the current user's information: user: unknown userid 30001
singularity-ce> INFO:    Creating Singularity man pages at /build/source/builddir/nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/share/man/man1
singularity-ce>  CNI PLUGIN dhcp
singularity-ce>  CNI PLUGIN host-local
singularity-ce>  CNI PLUGIN static
singularity-ce>  CNI PLUGIN bridge
singularity-ce>  CNI PLUGIN host-device
singularity-ce>  CNI PLUGIN ipvlan
singularity-ce>  CNI PLUGIN loopback
singularity-ce>  CNI PLUGIN macvlan
singularity-ce>  CNI PLUGIN ptp
singularity-ce>  CNI PLUGIN tap
singularity-ce>  CNI PLUGIN vlan
singularity-ce>  CNI PLUGIN bandwidth
singularity-ce>  CNI PLUGIN firewall
singularity-ce>  CNI PLUGIN portmap
singularity-ce>  CNI PLUGIN sbr
singularity-ce>  CNI PLUGIN tuning
singularity-ce>  CNI PLUGIN vrf
singularity-ce>  GO clean -cache
singularity-ce>  GO /build/source/builddir/cmd/starter/c/starter
singularity-ce>  GEN /build/source/scripts/go-test
singularity-ce>  GO /build/source/builddir/singularity-buildkitd
singularity-ce>     [+] GO_TAGS "sylog singularity_engine fakeroot_engine apparmor selinux seccomp"
singularity-ce> make: Leaving directory '/build/source/builddir'
singularity-ce> buildPhase completed in 5 minutes 50 seconds
singularity-ce> Running phase: checkPhase
singularity-ce> /nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1760: getGoDirs: command not found
singularity-ce> Running phase: glibPreInstallPhase
singularity-ce> Running phase: installPhase
singularity-ce> make: Entering directory '/build/source/builddir'
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/bin/singularity
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/share/bash-completion/completions/singularity
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/singularity.conf
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/remote.yaml
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/share/man/man1
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/dhcp
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/host-local
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/static
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/bridge
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/host-device
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/ipvlan
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/loopback
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/macvlan
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/ptp
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/tap
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/vlan
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/bandwidth
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/firewall
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/portmap
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/sbr
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/tuning
singularity-ce>  INSTALL CNI PLUGIN /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/vrf
singularity-ce>  INSTALL CNI CONFIGURATION FILES
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/bin/starter
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/var/lib/singularity/mnt/session
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/bin/run-singularity
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/capability.json
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/ecl.toml
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/seccomp-profiles/default.json
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/nvliblist.conf
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/rocmliblist.conf
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/cgroups/cgroups.toml
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/etc/singularity/global-pgp-public
singularity-ce>  INSTALL /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/bin/singularity-buildkitd
singularity-ce>  DONE
singularity-ce> make: Leaving directory '/build/source/builddir'
singularity-ce> Running phase: fixupPhase
singularity-ce> shrinking RPATHs of ELF executables and libraries in /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/firewall
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/ptp
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/vrf
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/bandwidth
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/bridge
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/dhcp
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/ipvlan
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/portmap
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/tap
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/loopback
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/vlan
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/static
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/host-device
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/host-local
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/macvlan
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/sbr
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/cni/tuning
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/bin/singularity-buildkitd
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec/singularity/bin/starter
singularity-ce> shrinking /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/bin/singularity
singularity-ce> checking for references to /build/ in /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6...
singularity-ce> gzipping man pages under /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/share/man/
singularity-ce> patching script interpreter paths in /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6
singularity-ce> /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/bin/run-singularity: interpreter directive changed from "#!/bin/sh" to "/nix/store/35yc81pz0q5yba14lxhn5r3jx5yg6c3l-bash-interactive-5.3p3/bin/sh"
singularity-ce> stripping (with command strip and flags -S -p) in  /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/libexec /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/bin
singularity-ce> Running phase: installCheckPhase
singularity-ce> Executing versionCheckPhase
singularity-ce> Successfully managed to find version 4.3.6 in the output of the command /nix/store/b9267lnkkfr84j4kgvfycsgw9hcavxab-singularity-ce-4.3.6/bin/singularity --version
singularity-ce> WARNING: Could not lookup the current user's information: user: unknown userid 30001
singularity-ce> singularity-ce version 4.3.6
singularity-ce> Finished versionCheckPhase
singularity-ce> no Makefile or custom installCheckPhase, doing nothing
singularity-image-hello-cowsay.sif> structuredAttrs is enabled
singularity-image-hello-cowsay.sif> Formatting 'disk-image/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:33Z WARN  virtiofsd::passthrough] Failed to open file handle for the root node: Operation not permitted (os error 1)
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:33Z WARN  virtiofsd::passthrough] Failed to open file handle for the root node: Operation not permitted (os error 1)
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:33Z WARN  virtiofsd::passthrough] File handles do not appear safe to use, disabling file handles altogether
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:33Z WARN  virtiofsd::passthrough] File handles do not appear safe to use, disabling file handles altogether
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:33Z INFO  virtiofsd] Waiting for vhost-user socket connection...
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:33Z INFO  virtiofsd] Waiting for vhost-user socket connection...
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:34Z INFO  virtiofsd] Client connected, servicing requests
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:34Z INFO  virtiofsd] Client connected, servicing requests
singularity-image-hello-cowsay.sif> cSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)
singularity-image-hello-cowsay.sif>
singularity-image-hello-cowsay.sif>
singularity-image-hello-cowsay.sif> iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1A50+3EF31A50 CA00
singularity-image-hello-cowsay.sif>
singularity-image-hello-cowsay.sif>
singularity-image-hello-cowsay.sif>
singularity-image-hello-cowsay.sif> Booting from ROM...
singularity-image-hello-cowsay.sif> Probing EDD (edd=off to disable)... ocloading kernel modules...
singularity-image-hello-cowsay.sif> mounting Nix store...
singularity-image-hello-cowsay.sif> mounting host's temporary directory...
singularity-image-hello-cowsay.sif> starting stage 2 (/nix/store/jisnaa2nj57vlqyhf9243bfnn88g5wsi-vm-run-stage2)
singularity-image-hello-cowsay.sif> structuredAttrs is enabled
singularity-image-hello-cowsay.sif> structuredAttrs is enabled
singularity-image-hello-cowsay.sif> mke2fs 1.47.3 (8-Jul-2025)
singularity-image-hello-cowsay.sif> Discarding device blocks: done
singularity-image-hello-cowsay.sif> Creating filesystem with 262144 4k blocks and 65536 inodes
singularity-image-hello-cowsay.sif> Filesystem UUID: 45308844-d932-4160-9e0c-8946a9de1441
singularity-image-hello-cowsay.sif> Superblock backups stored on blocks:
singularity-image-hello-cowsay.sif>     32768, 98304, 163840, 229376
singularity-image-hello-cowsay.sif>
singularity-image-hello-cowsay.sif> Allocating group tables: done
singularity-image-hello-cowsay.sif> Writing inode tables: done
singularity-image-hello-cowsay.sif> Creating journal (8192 blocks): done
singularity-image-hello-cowsay.sif> Writing superblocks and filesystem accounting information: done
singularity-image-hello-cowsay.sif>
singularity-image-hello-cowsay.sif> WARNING: Unable to get key server client configuration: error making request to server: Get "https://cloud.sylabs.io/assets/config/config.prod.json": dial tcp: lookup cloud.sylabs.io on [::1]:53: read udp [::1]:56312->[::1]:53: read: connection refused
singularity-image-hello-cowsay.sif> INFO:    Starting build...
singularity-image-hello-cowsay.sif> INFO:    Extracting local image...
singularity-image-hello-cowsay.sif> INFO:    Inserting Singularity configuration...
singularity-image-hello-cowsay.sif> INFO:    Creating SIF file...
singularity-image-hello-cowsay.sif> INFO:    Build complete: /nix/store/ppl70p3cdbvzxwfqqcixcd171ndzj919-singularity-image-hello-cowsay.sif
singularity-image-hello-cowsay.sif> [   17.450392] reboot: Power down
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:52Z INFO  virtiofsd] Client disconnected, shutting down
singularity-image-hello-cowsay.sif> [2025-12-16T17:35:52Z INFO  virtiofsd] Client disconnected, shutting down
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
</pre>

Source hash checked with `nix-prefetch-github`.
```console
[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix run nixpkgs-local#nix-prefetch-github -- --rev refs/tags/v4.3.6 sylabs singularity
{
    "owner": "sylabs",
    "repo": "singularity",
    "rev": "2c5f00f11497b7fb072c39ec72448b957d92c7a0",
    "hash": "sha256-qIpKogLQAz5WVPYsUwldR4KZvrlEFuIO1Lxp9Dcs52U="
}
```
Command:
```bash
nix build --no-link --print-out-paths -L --impure --expr '(import ./. { }).singularity.overrideAttrs (previousAttrs: { vendorHash = ""; })'
```
Partial build log about fake-hash hash-mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/c21nnb1c730c8jwjw1n7aawnm3cypy9l-singularity-ce-4.3.6-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-cFeX4zqTegK5oaT+P/4/EoS3161GPMvsZt2Jq2kmI7U=
error: 1 dependencies of derivation '/nix/store/41089w8vy1x7djaz4259zyv1bxkvp3hj-singularity-ce-4.3.6.drv' failed to build
```
Build log with `vendorHash` overridden with an empty string
<pre>
[shamrock@nixos-202503:~/Projects/NixOS/nixpkgs]$ nix build --no-link --print-out-paths -L --impure --expr '(builtins.getFlake "github:NixOS/nixpkgs/refs/pull/471387/head").legacyPackages.${builtins.currentSystem}.singularity.overrideAttrs (previousAttrs: { vendorHash = ""; })'
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
singularity-ce> Running phase: unpackPhase
singularity-ce> unpacking source archive /nix/store/8bf7v42196m7pskl9wacvwyv5lka9hr5-source
singularity-ce> source root is source
singularity-ce> Running phase: patchPhase
singularity-ce> patching script interpreter paths in  makeit e2e scripts mlocal/scripts
singularity-ce> find: '': No such file or directory
singularity-ce> makeit/genmod.awk: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin/awk -f"
singularity-ce> makeit/gengodep: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> makeit/install.sh: interpreter directive changed from "#!/bin/sh -" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh -"
singularity-ce> e2e/verify/ocspcertificates/download_chain.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
singularity-ce> e2e/verify/ocspresponder/standalone/add_cert_to_index.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> e2e/testdata/runscript.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/make-dist.sh: interpreter directive changed from "#!/bin/sh -" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh -"
singularity-ce> scripts/update-license-dependencies.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/e2e-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/test-sudo: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> scripts/get-version: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
singularity-ce> Running phase: updateAutotoolsGnuConfigScriptsPhase
singularity-ce> Running phase: configurePhase
singularity-ce> Running phase: buildPhase
singularity-ce> go: downloading github.com/spf13/cobra v1.10.2
singularity-ce> go: downloading github.com/spf13/pflag v1.0.10
singularity-ce> go: downloading golang.org/x/sys v0.39.0
singularity-ce> go: downloading github.com/pkg/errors v0.9.1
singularity-ce> go: downloading gotest.tools/v3 v3.5.2
singularity-ce> go: downloading github.com/google/uuid v1.6.0
singularity-ce> go: downloading tags.cncf.io/container-device-interface/specs-go v1.0.0
singularity-ce> go: downloading gotest.tools v2.2.0+incompatible
singularity-ce> go: downloading tags.cncf.io/container-device-interface v1.0.1
singularity-ce> go: downloading github.com/opencontainers/cgroups v0.0.5
singularity-ce> go: downloading github.com/docker/docker v28.5.2+incompatible
singularity-ce> go: downloading github.com/google/go-containerregistry v0.20.6
singularity-ce> go: downloading github.com/sylabs/sif/v2 v2.22.0
singularity-ce> go: downloading github.com/Netflix/go-expect v0.0.0-20220104043353-73e0943537d2
singularity-ce> go: downloading github.com/adigunhammedolalekan/registry-auth v0.0.0-20200730122110-8cde180a3a60
singularity-ce> go: downloading github.com/buger/jsonparser v1.1.1
singularity-ce> go: downloading github.com/ccoveille/go-safecast v1.8.2
singularity-ce> go: downloading github.com/docker/distribution v2.8.3+incompatible
singularity-ce> go: downloading github.com/sirupsen/logrus v1.9.3
singularity-ce> go: downloading github.com/opencontainers/runtime-spec v1.2.1
singularity-ce> go: downloading github.com/sylabs/oci-tools v0.18.0
singularity-ce> go: downloading github.com/sigstore/cosign/v2 v2.6.1
singularity-ce> go: downloading github.com/ProtonMail/go-crypto v1.3.0
singularity-ce> go: downloading github.com/docker/go-units v0.5.0
singularity-ce> go: downloading github.com/fatih/color v1.18.0
singularity-ce> go: downloading github.com/shopspring/decimal v1.4.0
singularity-ce> go: downloading github.com/sigstore/sigstore v1.9.6-0.20250729224751-181c5d3339b3
singularity-ce> go: downloading github.com/sylabs/scs-key-client v0.7.9
singularity-ce> go: downloading github.com/sylabs/scs-library-client v1.4.14
singularity-ce> go: downloading golang.org/x/term v0.38.0
singularity-ce> go: downloading github.com/blang/semver/v4 v4.0.0
singularity-ce> go: downloading github.com/containerd/containerd/v2 v2.2.0
singularity-ce> go: downloading github.com/blang/semver v3.5.1+incompatible
singularity-ce> go: downloading github.com/containerd/go-runc v1.1.0
singularity-ce> go: downloading github.com/coreos/go-systemd/v22 v22.6.0
singularity-ce> go: downloading github.com/containerd/continuity v0.4.5
singularity-ce> go: downloading github.com/containerd/platforms v1.0.0-rc.2
singularity-ce> go: downloading github.com/gofrs/flock v0.13.0
singularity-ce> go: downloading github.com/moby/buildkit v0.26.2
singularity-ce> go: downloading github.com/moby/sys/user v0.4.0
singularity-ce> go: downloading github.com/opencontainers/image-spec v1.1.1
singularity-ce> go: downloading go.etcd.io/bbolt v1.4.3
singularity-ce> go: downloading golang.org/x/sync v0.19.0
singularity-ce> go: downloading google.golang.org/grpc v1.77.0
singularity-ce> go: downloading github.com/buger/goterm v1.0.4
singularity-ce> go: downloading golang.org/x/text v0.32.0
singularity-ce> go: downloading gopkg.in/yaml.v3 v3.0.1
singularity-ce> go: downloading github.com/containernetworking/plugins v1.9.0
singularity-ce> go: downloading mvdan.cc/sh/v3 v3.12.0
singularity-ce> go: downloading github.com/samber/lo v1.52.0
singularity-ce> go: downloading github.com/docker/cli v29.1.3+incompatible
singularity-ce> go: downloading golang.org/x/crypto v0.46.0
singularity-ce> go: downloading github.com/cyphar/filepath-securejoin v0.6.0
singularity-ce> go: downloading github.com/inconshreveable/mousetrap v1.1.0
singularity-ce> go: downloading github.com/go-log/log v0.2.0
singularity-ce> go: downloading github.com/sylabs/scs-build-client v0.9.20
singularity-ce> go: downloading github.com/cpuguy83/go-md2man/v2 v2.0.7
singularity-ce> go: downloading go.yaml.in/yaml/v3 v3.0.4
singularity-ce> go: downloading github.com/opencontainers/runc v1.3.3
singularity-ce> go: downloading github.com/pelletier/go-toml/v2 v2.2.4
singularity-ce> go: downloading github.com/vbauerster/mpb/v8 v8.11.2
singularity-ce> go: downloading github.com/sylabs/json-resp v0.9.5
singularity-ce> go: downloading github.com/sebdah/goldie/v2 v2.8.0
singularity-ce> go: downloading github.com/apex/log v1.9.0
singularity-ce> go: downloading github.com/containers/image/v5 v5.36.2
singularity-ce> go: downloading github.com/pelletier/go-toml v1.9.5
singularity-ce> go: downloading github.com/opencontainers/umoci v0.6.0
singularity-ce> go: downloading github.com/google/go-cmp v0.7.0
singularity-ce> go: downloading golang.org/x/mod v0.30.0
singularity-ce> go: downloading github.com/sylabs/squashfs v1.0.4
singularity-ce> go: downloading github.com/moby/sys/mountinfo v0.7.2
singularity-ce> go: downloading github.com/moby/sys/userns v0.1.0
singularity-ce> go: downloading github.com/gosimple/slug v1.15.0
singularity-ce> go: downloading github.com/moby/profiles/seccomp v0.1.0
singularity-ce> go: downloading github.com/creack/pty v1.1.24
singularity-ce> go: downloading github.com/docker/libtrust v0.0.0-20160708172513-aabc10ec26b7
singularity-ce> go: downloading gopkg.in/yaml.v2 v2.4.0
singularity-ce> go: downloading github.com/gorilla/mux v1.8.1
singularity-ce> go: downloading github.com/moby/term v0.5.2
singularity-ce> go: downloading github.com/seccomp/libseccomp-golang v0.11.1
singularity-ce> go: downloading github.com/distribution/reference v0.6.0
singularity-ce> go: downloading github.com/opencontainers/selinux v1.13.1
singularity-ce> go: downloading github.com/docker/go-metrics v0.0.1
singularity-ce> go: downloading github.com/gorilla/handlers v1.5.1
singularity-ce> go: downloading github.com/garyburd/redigo v0.0.0-20150301180006-535138d7bcd7
singularity-ce> go: downloading github.com/opencontainers/go-digest v1.0.0
singularity-ce> go: downloading github.com/opencontainers/runtime-tools v0.9.1-0.20250523060157-0ea5ed0382a2
singularity-ce> go: downloading github.com/astromechza/etcpwdparse v0.0.0-20170319193008-f0e5f0779716
singularity-ce> go: downloading github.com/containernetworking/cni v1.3.0
singularity-ce> go: downloading github.com/moby/go-archive v0.1.0
singularity-ce> go: downloading github.com/moby/sys/sequential v0.6.0
singularity-ce> go: downloading github.com/Microsoft/go-winio v0.6.2
singularity-ce> go: downloading github.com/containerd/errdefs v1.0.0
singularity-ce> go: downloading github.com/containerd/errdefs/pkg v0.3.0
singularity-ce> go: downloading github.com/docker/go-connections v0.5.0
singularity-ce> go: downloading go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp v0.62.0
singularity-ce> go: downloading go.opentelemetry.io/otel/trace v1.38.0
singularity-ce> go: downloading github.com/mattn/go-colorable v0.1.14
singularity-ce> go: downloading github.com/mattn/go-isatty v0.0.20
singularity-ce> go: downloading go.opentelemetry.io/otel v1.38.0
singularity-ce> go: downloading github.com/mitchellh/go-homedir v1.1.0
singularity-ce> go: downloading github.com/cyberphone/json-canonicalization v0.0.0-20241213102144-19d51d7fe467
singularity-ce> go: downloading github.com/digitorus/timestamp v0.0.0-20231217203849-220c5c2851b7
singularity-ce> go: downloading github.com/go-openapi/runtime v0.28.0
singularity-ce> go: downloading github.com/go-openapi/strfmt v0.23.0
singularity-ce> go: downloading github.com/go-openapi/swag v0.24.1
singularity-ce> go: downloading github.com/google/certificate-transparency-go v1.3.2
singularity-ce> go: downloading github.com/in-toto/in-toto-golang v0.9.0
singularity-ce> go: downloading github.com/nozzle/throttler v0.0.0-20180817012639-2ea982251481
singularity-ce> go: downloading github.com/secure-systems-lab/go-securesystemslib v0.9.1
singularity-ce> go: downloading github.com/sigstore/protobuf-specs v0.5.0
singularity-ce> go: downloading github.com/sigstore/rekor v1.4.2
singularity-ce> go: downloading github.com/sigstore/sigstore-go v1.1.3
singularity-ce> go: downloading github.com/sigstore/timestamp-authority v1.2.9
singularity-ce> go: downloading github.com/transparency-dev/merkle v0.0.2
singularity-ce> go: downloading github.com/letsencrypt/boulder v0.0.0-20240620165639-de9c06129bec
singularity-ce> go: downloading github.com/containerd/log v0.1.0
singularity-ce> go: downloading github.com/containerd/containerd/api v1.10.0
singularity-ce> go: downloading github.com/containerd/typeurl/v2 v2.2.3
singularity-ce> go: downloading github.com/Microsoft/hcsshim v0.14.0-rc.1
singularity-ce> go: downloading github.com/klauspost/compress v1.18.1
singularity-ce> go: downloading github.com/moby/locker v1.0.1
singularity-ce> go: downloading github.com/containerd/console v1.0.5
singularity-ce> go: downloading github.com/containerd/accelerated-container-image v1.3.0
singularity-ce> go: downloading github.com/containerd/nydus-snapshotter v0.15.4
singularity-ce> go: downloading github.com/mitchellh/hashstructure/v2 v2.0.2
singularity-ce> go: downloading go.opentelemetry.io/otel/sdk v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/proto/otlp v1.7.1
singularity-ce> go: downloading github.com/tonistiigi/fsutil v0.0.0-20250605211040-586307ad452f
singularity-ce> go: downloading go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc v0.61.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlptrace v1.38.0
singularity-ce> go: downloading google.golang.org/protobuf v1.36.10
singularity-ce> go: downloading github.com/prometheus/procfs v0.16.1
singularity-ce> go: downloading github.com/golang/protobuf v1.5.4
singularity-ce> go: downloading github.com/planetscale/vtprotobuf v0.6.1-0.20240319094008-0393e58bdf10
singularity-ce> go: downloading google.golang.org/genproto/googleapis/rpc v0.0.0-20251022142026-3a174f9686a8
singularity-ce> go: downloading google.golang.org/genproto v0.0.0-20250811230008-5f3141c8851a
singularity-ce> go: downloading github.com/moby/docker-image-spec v1.3.1
singularity-ce> go: downloading github.com/moby/sys/signal v0.7.1
singularity-ce> go: downloading golang.org/x/net v0.47.0
singularity-ce> go: downloading github.com/tonistiigi/go-archvariant v1.0.0
singularity-ce> go: downloading github.com/containerd/go-cni v1.1.13
singularity-ce> go: downloading github.com/tonistiigi/go-csvvalue v0.0.0-20240814133006-030d3b2625d0
singularity-ce> go: downloading github.com/vishvananda/netlink v1.3.1
singularity-ce> go: downloading github.com/insomniacslk/dhcp v0.0.0-20240829085014-a3a4c1f04475
singularity-ce> go: downloading github.com/coreos/go-iptables v0.8.0
singularity-ce> go: downloading github.com/godbus/dbus/v5 v5.1.0
singularity-ce> go: downloading github.com/alexflint/go-filemutex v1.3.0
singularity-ce> go: downloading github.com/mattn/go-shellwords v1.0.12
singularity-ce> go: downloading sigs.k8s.io/knftables v0.0.18
singularity-ce> go: downloading github.com/hashicorp/go-cleanhttp v0.5.2
singularity-ce> go: downloading github.com/morikuni/aec v1.0.0
singularity-ce> go: downloading github.com/tonistiigi/units v0.0.0-20180711220420-6950e57a87ea
singularity-ce> go: downloading github.com/tonistiigi/vt100 v0.0.0-20240514184818-90bafcd6abab
singularity-ce> go: downloading golang.org/x/time v0.14.0
singularity-ce> go: downloading github.com/gorilla/websocket v1.5.4-0.20250319132907-e064f32e3674
singularity-ce> go: downloading github.com/russross/blackfriday/v2 v2.1.0
singularity-ce> go: downloading github.com/cilium/ebpf v0.17.3
singularity-ce> go: downloading github.com/containerd/stargz-snapshotter/estargz v0.17.0
singularity-ce> go: downloading github.com/acarl005/stripansi v0.0.0-20180116102854-5a71ef0e047d
singularity-ce> go: downloading github.com/mattn/go-runewidth v0.0.19
singularity-ce> go: downloading github.com/VividCortex/ewma v1.2.0
singularity-ce> go: downloading github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2
singularity-ce> go: downloading github.com/sergi/go-diff v1.4.0
singularity-ce> go: downloading github.com/AdaLogics/go-fuzz-headers v0.0.0-20240806141605-e8a1dd7889d6
singularity-ce> go: downloading github.com/rootless-containers/proto/go-proto v0.0.0-20230421021042-4cd87ebadd67
singularity-ce> go: downloading github.com/vbatts/go-mtree v0.6.1-0.20250911112631-8307d76bc1b9
singularity-ce> go: downloading github.com/gosimple/unidecode v1.0.1
singularity-ce> go: downloading github.com/fsnotify/fsnotify v1.9.0
singularity-ce> go: downloading sigs.k8s.io/yaml v1.6.0
singularity-ce> go: downloading cyphar.com/go-pathrs v0.2.1
singularity-ce> go: downloading github.com/felixge/httpsnoop v1.0.4
singularity-ce> go: downloading github.com/prometheus/client_golang v1.23.2
singularity-ce> go: downloading github.com/hashicorp/go-multierror v1.1.1
singularity-ce> go: downloading github.com/xeipuuv/gojsonschema v1.2.0
singularity-ce> go: downloading github.com/moby/patternmatcher v0.6.0
singularity-ce> go: downloading github.com/cloudflare/circl v1.6.1
singularity-ce> go: downloading go.opentelemetry.io/otel/metric v1.38.0
singularity-ce> go: downloading github.com/digitorus/pkcs7 v0.0.0-20230818184609-3a137a874352
singularity-ce> go: downloading github.com/asaskevich/govalidator v0.0.0-20230301143203-a9d515a09cc2
singularity-ce> go: downloading github.com/go-openapi/errors v0.22.2
singularity-ce> go: downloading github.com/mitchellh/mapstructure v1.5.1-0.20231216201459-8508981c8b6c
singularity-ce> go: downloading github.com/oklog/ulid v1.3.1
singularity-ce> go: downloading go.mongodb.org/mongo-driver v1.14.0
singularity-ce> go: downloading github.com/go-openapi/swag/cmdutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/conv v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/fileutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/jsonname v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/jsonutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/loading v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/mangling v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/netutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/stringutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/typeutils v0.24.0
singularity-ce> go: downloading github.com/go-openapi/swag/yamlutils v0.24.0
singularity-ce> go: downloading github.com/shibumi/go-pathspec v1.3.0
singularity-ce> go: downloading google.golang.org/genproto/googleapis/api v0.0.0-20251022142026-3a174f9686a8
singularity-ce> go: downloading github.com/go-openapi/validate v0.24.0
singularity-ce> go: downloading golang.org/x/exp v0.0.0-20250911091902-df9299821621
singularity-ce> go: downloading github.com/spf13/viper v1.20.1
singularity-ce> go: downloading github.com/in-toto/attestation v1.1.2
singularity-ce> go: downloading github.com/theupdateframework/go-tuf/v2 v2.2.0
singularity-ce> go: downloading github.com/theupdateframework/go-tuf v0.7.0
singularity-ce> go: downloading github.com/sigstore/rekor-tiles v0.1.11
singularity-ce> go: downloading github.com/containerd/ttrpc v1.2.7
singularity-ce> go: downloading github.com/gogo/protobuf v1.3.2
singularity-ce> go: downloading github.com/titanous/rocacheck v0.0.0-20171023193734-afe73141d399
singularity-ce> go: downloading github.com/armon/circbuf v0.0.0-20190214190532-5111143e8da2
singularity-ce> go: downloading go.opentelemetry.io/contrib/instrumentation/net/http/httptrace/otelhttptrace v0.61.0
singularity-ce> go: downloading github.com/google/shlex v0.0.0-20191202100458-e7afc7fbc510
singularity-ce> go: downloading github.com/cespare/xxhash/v2 v2.3.0
singularity-ce> go: downloading github.com/grpc-ecosystem/grpc-gateway/v2 v2.27.2
singularity-ce> go: downloading github.com/containerd/fifo v1.1.0
singularity-ce> go: downloading github.com/tonistiigi/dchapes-mode v0.0.0-20250318174251-73d941a28323
singularity-ce> go: downloading github.com/sasha-s/go-deadlock v0.3.5
singularity-ce> go: downloading github.com/vishvananda/netns v0.0.5
singularity-ce> go: downloading github.com/package-url/packageurl-go v0.1.1
singularity-ce> go: downloading github.com/spdx/tools-golang v0.5.5
singularity-ce> go: downloading github.com/moby/policy-helpers v0.0.0-20251105011237-bcaa71c99f14
singularity-ce> go: downloading github.com/moby/sys/reexec v0.1.0
singularity-ce> go: downloading github.com/safchain/ethtool v0.6.2
singularity-ce> go: downloading github.com/networkplumbing/go-nft v0.4.0
singularity-ce> go: downloading github.com/u-root/uio v0.0.0-20240224005618-d2acac8f3701
singularity-ce> go: downloading github.com/mdlayher/packet v1.1.2
singularity-ce> go: downloading github.com/dustin/go-humanize v1.0.1
singularity-ce> go: downloading github.com/docker/docker-credential-helpers v0.9.3
singularity-ce> go: downloading github.com/clipperhouse/uax29/v2 v2.3.0
singularity-ce> go: downloading github.com/vbatts/tar-split v0.12.2
singularity-ce> go: downloading github.com/containers/storage v1.59.1
singularity-ce> go: downloading github.com/klauspost/pgzip v1.2.6
singularity-ce> go: downloading github.com/moby/sys/capability v0.4.0
singularity-ce> go: downloading go.yaml.in/yaml/v2 v2.4.2
singularity-ce> go: downloading github.com/Azure/go-ansiterm v0.0.0-20250102033503-faa5f7b0171c
singularity-ce> go: downloading github.com/hashicorp/errwrap v1.1.0
singularity-ce> go: downloading github.com/prometheus/common v0.66.1
singularity-ce> go: downloading github.com/beorn7/perks v1.0.1
singularity-ce> go: downloading github.com/prometheus/client_model v0.6.2
singularity-ce> go: downloading github.com/moby/sys/atomicwriter v0.1.0
singularity-ce> go: downloading github.com/xeipuuv/gojsonreference v0.0.0-20180127040603-bd5ef7bd5415
singularity-ce> go: downloading github.com/go-logr/logr v1.4.3
singularity-ce> go: downloading github.com/mailru/easyjson v0.9.0
singularity-ce> go: downloading github.com/opentracing/opentracing-go v1.2.0
singularity-ce> go: downloading github.com/go-chi/chi/v5 v5.2.3
singularity-ce> go: downloading go.uber.org/zap v1.27.0
singularity-ce> go: downloading github.com/jedisct1/go-minisign v0.0.0-20230811132847-661be99b8267
singularity-ce> go: downloading github.com/go-openapi/analysis v0.23.0
singularity-ce> go: downloading github.com/go-openapi/jsonpointer v0.21.0
singularity-ce> go: downloading github.com/go-openapi/loads v0.22.0
singularity-ce> go: downloading github.com/go-openapi/spec v0.21.0
singularity-ce> go: downloading github.com/go-viper/mapstructure/v2 v2.4.0
singularity-ce> go: downloading github.com/sagikazarmark/locafero v0.7.0
singularity-ce> go: downloading github.com/spf13/afero v1.12.0
singularity-ce> go: downloading github.com/spf13/cast v1.7.1
singularity-ce> go: downloading github.com/cenkalti/backoff/v5 v5.0.3
singularity-ce> go: downloading github.com/transparency-dev/formats v0.0.0-20250421220931-bb8ad4d07c26
singularity-ce> go: downloading github.com/syndtr/goleveldb v1.0.1-0.20220721030215-126854af5e6d
singularity-ce> go: downloading github.com/go-jose/go-jose/v4 v4.1.3
singularity-ce> go: downloading go.opencensus.io v0.24.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetricgrpc v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetrichttp v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp v1.38.0
singularity-ce> go: downloading go.opentelemetry.io/otel/sdk/metric v1.38.0
singularity-ce> go: downloading github.com/go-logr/stdr v1.2.2
singularity-ce> go: downloading go.opentelemetry.io/auto/sdk v1.2.1
singularity-ce> go: downloading github.com/agext/levenshtein v1.2.3
singularity-ce> go: downloading github.com/petermattis/goid v0.0.0-20240813172612-4fcff4a6cae7
singularity-ce> go: downloading github.com/hiddeco/sshsig v0.2.0
singularity-ce> go: downloading github.com/hashicorp/go-immutable-radix/v2 v2.1.0
singularity-ce> go: downloading github.com/hashicorp/golang-lru/v2 v2.0.7
singularity-ce> go: downloading github.com/josharian/native v1.1.0
singularity-ce> go: downloading github.com/mdlayher/socket v0.5.1
singularity-ce> go: downloading github.com/pierrec/lz4/v4 v4.1.21
singularity-ce> go: downloading github.com/therootcompany/xz v1.0.1
singularity-ce> go: downloading github.com/ulikunitz/xz v0.5.14
singularity-ce> go: downloading github.com/clipperhouse/stringish v0.1.1
singularity-ce> go: downloading github.com/munnerz/goautoneg v0.0.0-20191010083416-a7dc8b61c822
singularity-ce> go: downloading github.com/xeipuuv/gojsonpointer v0.0.0-20190905194746-02993c407bfb
singularity-ce> go: downloading github.com/josharian/intern v1.0.0
singularity-ce> go: downloading github.com/hashicorp/go-retryablehttp v0.7.8
singularity-ce> go: downloading github.com/coreos/go-oidc/v3 v3.14.1
singularity-ce> go: downloading github.com/segmentio/ksuid v1.0.4
singularity-ce> go: downloading github.com/skratchdot/open-golang v0.0.0-20200116055534-eef842397966
singularity-ce> go: downloading golang.org/x/oauth2 v0.32.0
singularity-ce> go: downloading github.com/sassoftware/relic v7.2.1+incompatible
singularity-ce> go: downloading go.uber.org/multierr v1.11.0
singularity-ce> go: downloading github.com/sourcegraph/conc v0.3.0
singularity-ce> go: downloading github.com/subosito/gotenv v1.6.0
singularity-ce> go: downloading github.com/transparency-dev/tessera v1.0.0-rc3
singularity-ce> go: downloading github.com/go-openapi/jsonreference v0.21.0
singularity-ce> go: downloading github.com/containerd/cgroups/v3 v3.1.0
singularity-ce> go: downloading github.com/golang/groupcache v0.0.0-20241129210726-2c02b8208cf8
singularity-ce> go: downloading github.com/moby/sys/mount v0.3.4
singularity-ce> go: downloading github.com/anchore/go-struct-converter v0.0.0-20221118182256-c68fdcfa2092
singularity-ce> go: downloading k8s.io/klog/v2 v2.130.1
singularity-ce> go: downloading cloud.google.com/go/spanner v1.84.1
singularity-ce> go: downloading cloud.google.com/go v0.121.6
singularity-ce> go: downloading cloud.google.com/go/storage v1.56.1
singularity-ce> go: downloading google.golang.org/api v0.248.0
singularity-ce> go: downloading github.com/golang/snappy v0.0.4
singularity-ce> go: downloading cloud.google.com/go/iam v1.5.2
singularity-ce> go: downloading cloud.google.com/go/longrunning v0.6.7
singularity-ce> go: downloading cloud.google.com/go/monitoring v1.24.2
singularity-ce> go: downloading github.com/googleapis/gax-go/v2 v2.15.0
singularity-ce> go: downloading github.com/GoogleCloudPlatform/grpc-gcp-go/grpcgcp v1.5.3
singularity-ce> go: downloading go.opentelemetry.io/contrib/detectors/gcp v1.38.0
singularity-ce> go: downloading cloud.google.com/go/auth v0.16.5
singularity-ce> go: downloading cloud.google.com/go/compute/metadata v0.9.0
singularity-ce> go: downloading github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/metric v0.53.0
singularity-ce> go: downloading cloud.google.com/go/auth/oauth2adapt v0.2.8
singularity-ce> go: downloading github.com/GoogleCloudPlatform/opentelemetry-operations-go/detectors/gcp v1.30.0
singularity-ce> go: downloading github.com/GoogleCloudPlatform/opentelemetry-operations-go/internal/resourcemapping v0.53.0
singularity-ce> go: downloading github.com/google/s2a-go v0.1.9
singularity-ce> go: downloading github.com/googleapis/enterprise-certificate-proxy v0.3.6
singularity-ce> go: downloading github.com/envoyproxy/go-control-plane/envoy v1.35.0
singularity-ce> go: downloading github.com/spiffe/go-spiffe/v2 v2.6.0
singularity-ce> go: downloading github.com/cncf/xds/go v0.0.0-20251022180443-0feb69152e9f
singularity-ce> go: downloading github.com/envoyproxy/protoc-gen-validate v1.2.1
singularity-ce> go: downloading cel.dev/expr v0.24.0
singularity-ce> buildPhase completed in 49 seconds
singularity-ce> Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/c21nnb1c730c8jwjw1n7aawnm3cypy9l-singularity-ce-4.3.6-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-cFeX4zqTegK5oaT+P/4/EoS3161GPMvsZt2Jq2kmI7U=
error: 1 dependencies of derivation '/nix/store/41089w8vy1x7djaz4259zyv1bxkvp3hj-singularity-ce-4.3.6.drv' failed to build
</pre>

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
