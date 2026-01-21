From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Wed, 21 Jan 2026 22:28:53 +0000
Message-ID: <474068.rc2714578944@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2713971831@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2713971831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2714578944
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  vendorHash = "sha256-xln/WmZbi0+rHqMMHRgt0ar/EaBDNscCsd/NckJZnMw=";
> +  proxyVendor = true;
> +  subPackages = [ "cmd/app" ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.appVersion=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.rev}"

Running the numbers quickly, `src.rev` seems to be the most common pattern as of 3d59048991eeabd7ef9ea388ab7529bc0e35ff47.

- 34 instances of `src.rev`

  ```console
  $ rg 'main\.commit.*src\.rev' -l
  pkgs/by-name/ek/eks-node-viewer/package.nix
  pkgs/by-name/ex/exoscale-cli/package.nix
  pkgs/by-name/gi/git-credential-gopass/package.nix
  pkgs/by-name/gi/github-mcp-server/package.nix
  pkgs/by-name/go/go-chromecast/package.nix
  pkgs/by-name/go/go-passbolt-cli/package.nix
  pkgs/by-name/go/gomarkdoc/package.nix
  pkgs/by-name/go/gopass-hibp/package.nix
  pkgs/by-name/go/gopass-jsonapi/package.nix
  pkgs/by-name/go/gopass-summon-provider/package.nix
  pkgs/by-name/go/gopass/package.nix
  pkgs/by-name/gp/gpython/package.nix
  pkgs/by-name/jq/jq-lsp/package.nix
  pkgs/by-name/k8/k8sgpt/package.nix
  pkgs/by-name/ku/kube-score/package.nix
  pkgs/by-name/la/lazynpm/package.nix
  pkgs/by-name/me/mermerd/package.nix
  pkgs/by-name/ok/okms-cli/package.nix
  pkgs/by-name/pa/parca-agent/package.nix
  pkgs/by-name/pa/parca-debuginfo/package.nix
  pkgs/by-name/pa/parca/package.nix
  pkgs/by-name/pa/patch2pr/package.nix
  pkgs/by-name/pa/pathvector/package.nix
  pkgs/by-name/re/relic/package.nix
  pkgs/by-name/re/renderizer/package.nix
  pkgs/by-name/re/resticprofile/package.nix
  pkgs/by-name/sc/scmpuff/package.nix
  pkgs/by-name/sc/screego/package.nix
  pkgs/by-name/sh/shiori/package.nix
  pkgs/by-name/sk/skeema/package.nix
  pkgs/by-name/st/steampipe/package.nix
  pkgs/by-name/te/termsvg/package.nix
  pkgs/by-name/te/terraform-mcp-server/package.nix
  pkgs/by-name/xq/xq-xml/package.nix
  pkgs/servers/monitoring/prometheus/mongodb-exporter.nix
  ```

- 17 instances of `version`

  ```console
  $ rg 'main\.commit.*version' -l
  pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
  pkgs/by-name/gh/ghalint/package.nix
  pkgs/by-name/gh/ghatm/package.nix
  pkgs/by-name/go/gocovsh/package.nix
  pkgs/by-name/go/golangci-lint/package.nix
  pkgs/by-name/gr/grpc-gateway/package.nix
  pkgs/by-name/k2/k2tf/package.nix
  pkgs/by-name/my/myks/package.nix
  pkgs/by-name/pi/pinact/package.nix
  pkgs/by-name/pm/pmtiles/package.nix
  pkgs/by-name/ps/pscale/package.nix
  pkgs/by-name/pv/pv-migrate/package.nix
  pkgs/by-name/re/resterm/package.nix
  pkgs/by-name/te/testkube/package.nix
  pkgs/by-name/tf/tfsort/package.nix
  pkgs/servers/nosql/influxdb2/cli.nix
  pkgs/servers/nosql/influxdb2/default.nix
  ```

- 5 instances of `src.tag`

  ```console
  $ rg 'main\.commit.*tag' -l | sort
  nixpkgs $ rg 'main\.commit.*src\.tag' -l | sort
  pkgs/by-name/au/autobrr/package.nix
  pkgs/by-name/cr/criticality-score/package.nix
  pkgs/by-name/go/gonzo/package.nix
  pkgs/by-name/ho/homebox/package.nix
  pkgs/by-name/tu/tuios/package.nix
  ```
