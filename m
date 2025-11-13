From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Thu, 13 Nov 2025 22:34:37 +0000
Message-ID: <440958.c3529995181@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3529995181
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still recommend just using `env.CGO_ENABLED = 0`, such that the normal build of `pkgs.wireguard-go` is already statically linked. I have the impression that this is very common among Nix packages of Go programs anyways, see below.

But I'm of course open to other suggestions.

```sh
$ grep -r 'env.CGO_ENABLED = 0' pkgs/
pkgs/by-name/te/temporal/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/te/terraform-plugin-docs/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/te/templ/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/az/az-pim-cli/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/br/brev-cli/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/bl/bluetuith/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ko/ko/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ea/earthly/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ea/easeprobe/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ra/ran/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/gt/gtrash/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/in/incus/client.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/jx/jx/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/co/commitizen-go/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/co/copywrite/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ma/matchbox-server/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/de/deck/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ch/chamber/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/do/docker-credential-gcr/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/do/docker-slim/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/k8/k8sgpt/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/kb/kbld/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/bu/buildkit-nix/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ht/httptap/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/fz/fzf/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/tr/traefik/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/sk/skeema/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/be/bee/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/pi/pinact/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/gi/git-pr/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/jq/jq-lsp/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/cu/cunicu/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/mo/mockgen/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/wi/wireguard-go/package.nix:    env.CGO_ENABLED = 0;
pkgs/by-name/ku/kubectl-gadget/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ku/kulala-fmt/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ku/kube-router/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ku/kubevela/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ku/kubedock/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ku/kubemq-community/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ka/kapp/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/op/opencode/package.nix:    env.CGO_ENABLED = 0;
pkgs/by-name/op/opengfw/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/sl/slsa-verifier/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ta/tailscale/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ta/tailscale-nginx-auth/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ki/kitty/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ki/kind/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/wu/wush/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/fe/ferretdb/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ci/civo/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/my/myks/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/gl/glasskube/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/gl/globalping-cli/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/k3/k3sup/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/no/nodeinfo/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ga/gat/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/sc/scrutiny-collector/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/sc/scrutiny/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/pa/pathvector/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/pu/pushup/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/kd/kdigger/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/po/pocketbase/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/po/podman-tui/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/wh/whoami/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/bi/bitrise/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/bi/bingo/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/en/ente-cli/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/en/endlessh-go/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/au/authentik/ldap.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/au/authentik/radius.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/au/authentik/package.nix:    env.CGO_ENABLED = 0;
pkgs/by-name/au/authentik/proxy.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/sm/smtprelay/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/fl/flclash/package.nix:    env.CGO_ENABLED = 0;
pkgs/by-name/fl/fluxcd-operator/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/va/vacuum-go/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/gq/gqlgen/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/go-httpbin/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/go-chromecast/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/gose/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/goimports-reviser/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/go2rtc/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/go-task/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/go-graft/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/go-judge/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/gowebly/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/go/goss/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/up/updatecli/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/na/nali/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/gv/gvisor/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/he/heimdall-proxy/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/he/hello-go/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/al/alda/package.nix:    env.CGO_ENABLED = 0;
pkgs/by-name/ty/tygo/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ho/homebox/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/fa/faas-cli/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/st/steampipe/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/st/stackit-cli/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/ar/arkade/package.nix:  env.CGO_ENABLED = 0;
pkgs/by-name/we/webmesh/package.nix:  env.CGO_ENABLED = 0;
pkgs/development/tools/continuous-integration/woodpecker/cli.nix:  env.CGO_ENABLED = 0;
pkgs/development/tools/continuous-integration/woodpecker/agent.nix:  env.CGO_ENABLED = 0;
pkgs/development/tools/devpod/default.nix:    env.CGO_ENABLED = 0;
pkgs/tools/misc/opentelemetry-collector/builder.nix:  env.CGO_ENABLED = 0;
pkgs/tools/misc/opentelemetry-collector/releases.nix:        env.CGO_ENABLED = 0;
pkgs/servers/minio/legacy_fs.nix:  env.CGO_ENABLED = 0;
pkgs/servers/minio/default.nix:  env.CGO_ENABLED = 0;
pkgs/servers/mail/mailpit/default.nix:  env.CGO_ENABLED = 0;
pkgs/applications/networking/cluster/terraform-providers/default.nix:      env.CGO_ENABLED = 0;
pkgs/applications/networking/cluster/helm/plugins/helm-cm-push.nix:  env.CGO_ENABLED = 0;
pkgs/applications/networking/discordo/default.nix:  env.CGO_ENABLED = 0;
```
