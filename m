From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Sun, 04 Oct 2026 13:23:00 +0000
Message-ID: <569875.rc4177819854@nixpkgs.nixlore.dev>
In-Reply-To: <569875.patch.16c9b9b34844@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev> <569875.patch.16c9b9b34844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#discussion_r4177819854
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -174,6 +168,10 @@
>    `[ "extensions::bearertokenauth::token=stub" ]`, or set
>    `services.opentelemetry-collector.validateConfigFile = false` to opt out.
>  
> +- Grafana no longer includes default data-sources as these were split out into apps.
> +  This is an issue when using `declarativePlugins`. Make sure to add
> +  `grafanaPlugins.tempo`, `grafanaPlugins.prometheus` & `grafanaPlugins.loki` as needed.
> +

Any reason not to include a full example? Given this paragraph the first thing I have to do is go to `search.nixos.org` to check where that attribute is. 

Roughly: 
For example: `services.grafana.declarativePlugins = [ pkgs.grafanaPlugins.prometheus ];`.
