From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix cross-build
Date: Fri, 05 Dec 2025 03:11:00 +0000
Message-ID: <467142.rc2591260657@nixpkgs.nixlore.dev>
In-Reply-To: <467142.patch.4efbf5545968@nixpkgs.nixlore.dev>
References: <467142@nixpkgs.nixlore.dev> <467142.patch.4efbf5545968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467142#discussion_r2591260657
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -62,42 +63,67 @@ buildGoModule (finalAttrs: {
> [...]
> +          ${lib.optionalString enableOVHCloud "echo - github.com/prometheus/prometheus/discovery/ovhcloud"}
> +          ${lib.optionalString enablePuppetDB "echo - github.com/prometheus/prometheus/discovery/puppetdb"}
> +          ${lib.optionalString enableScaleway "echo - github.com/prometheus/prometheus/discovery/scaleway"}
> +          ${lib.optionalString enableTriton "echo - github.com/prometheus/prometheus/discovery/triton"}
> +          ${lib.optionalString enableUyuni "echo - github.com/prometheus/prometheus/discovery/uyuni"}
> +          ${lib.optionalString enableVultr "echo - github.com/prometheus/prometheus/discovery/vultr"}
> +          ${lib.optionalString enableXDS "echo - github.com/prometheus/prometheus/discovery/xds"}
> +          ${lib.optionalString enableZookeeper "echo - github.com/prometheus/prometheus/discovery/zookeeper"}

```suggestion
            ${lib.optionalString enableAWS "echo - github.com/prometheus/prometheus/discovery/aws"}
            ${lib.optionalString enableAzure "echo - github.com/prometheus/prometheus/discovery/azure"}
            ${lib.optionalString enableConsul "echo - github.com/prometheus/prometheus/discovery/consul"}
            ${lib.optionalString enableDigitalOcean "echo - github.com/prometheus/prometheus/discovery/digitalocean"}
            ${lib.optionalString enableDNS "echo - github.com/prometheus/prometheus/discovery/dns"}
            ${lib.optionalString enableEureka "echo - github.com/prometheus/prometheus/discovery/eureka"}
            ${lib.optionalString enableGCE "echo - github.com/prometheus/prometheus/discovery/gce"}
            ${lib.optionalString enableHetzner "echo - github.com/prometheus/prometheus/discovery/hetzner"}
            ${lib.optionalString enableIONOS "echo - github.com/prometheus/prometheus/discovery/ionos"}
            ${lib.optionalString enableKubernetes "echo - github.com/prometheus/prometheus/discovery/kubernetes"}
            ${lib.optionalString enableLinode "echo - github.com/prometheus/prometheus/discovery/linode"}
            ${lib.optionalString enableMarathon "echo - github.com/prometheus/prometheus/discovery/marathon"}
            ${lib.optionalString enableMoby "echo - github.com/prometheus/prometheus/discovery/moby"}
            ${lib.optionalString enableNomad "echo - github.com/prometheus/prometheus/discovery/nomad"}
            ${lib.optionalString enableOpenstack "echo - github.com/prometheus/prometheus/discovery/openstack"}
            ${lib.optionalString enableOVHCloud "echo - github.com/prometheus/prometheus/discovery/ovhcloud"}
            ${lib.optionalString enablePuppetDB "echo - github.com/prometheus/prometheus/discovery/puppetdb"}
            ${lib.optionalString enableScaleway "echo - github.com/prometheus/prometheus/discovery/scaleway"}
            ${lib.optionalString enableTriton "echo - github.com/prometheus/prometheus/discovery/triton"}
            ${lib.optionalString enableUyuni "echo - github.com/prometheus/prometheus/discovery/uyuni"}
            ${lib.optionalString enableVultr "echo - github.com/prometheus/prometheus/discovery/vultr"}
            ${lib.optionalString enableXDS "echo - github.com/prometheus/prometheus/discovery/xds"}
            ${lib.optionalString enableZookeeper "echo - github.com/prometheus/prometheus/discovery/zookeeper"}
```

this indentation was already weird, but if you don't mind this is a good opportunity to fix it by indenting it 2 more spaces.
