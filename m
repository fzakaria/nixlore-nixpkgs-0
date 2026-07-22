From: "loispostula" <loispostula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana OnCall 1.16.11 Unauthenticated Token Hijack via Plugin Install Endpoint
Date: Wed, 22 Jul 2026 13:00:59 +0000
Message-ID: <544176.c5046066294@nixpkgs.nixlore.dev>
In-Reply-To: <544176@nixpkgs.nixlore.dev>
References: <544176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544176#issuecomment-5046066294
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False positive: nixpkgs only packages the frontend plugin bundle, not the affected component.

`grafanaPlugins.grafana-oncall-app` is built via the generic `grafanaPlugin` fetcher (`pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix`), which just `fetchurl`s the plugin zip from `grafana.com/api/plugins/grafana-oncall-app/versions/1.16.11/download` and installs it as-is:

```nix
{ grafanaPlugin, lib }:
grafanaPlugin {
  pname = "grafana-oncall-app";
  version = "1.16.11";
  zipHash = "sha256-e0CwwSSH9aqx78d96xy1ntmqb2NpRSEGIGNbVRpwr5E=";
  ...
}
```

That's a static Grafana panel/app frontend bundle. The vulnerability described in CVE-2026-63087 (see the [disclosure](https://github.com/geo-chen/oss/blob/main/oncall.md)) is entirely in the OnCall **engine**, the Django backend service. That engine is a separate service,  Nixpkgs does not package it.

Also worth noting for anyone tracking this: `grafana/oncall` was archived upstream on 2026-03-24 with no plans for a patch, so even if the engine were packaged here, this would need a downstream fix or removal rather than a version bump.

Closing as false positive per the [triage guidance](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing). Happy to reopen if someone finds the engine packaged somewhere I've missed.
