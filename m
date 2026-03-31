From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-libvirt-exporter: refactor
Date: Tue, 31 Mar 2026 09:56:05 +0000
Message-ID: <478425.rc3014814551@nixpkgs.nixlore.dev>
In-Reply-To: <478425.rc3006150157@nixpkgs.nixlore.dev>
References: <478425@nixpkgs.nixlore.dev> <478425.rc3006150157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478425#discussion_r3014814551
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -327,6 +323,7 @@ let
>            description = "Prometheus ${name} exporter service user";
>            isSystemUser = true;
>            inherit (conf) group;
> +          extraGroups = mkIf (name == "libvirt") [ "libvirtd" ];

> What systemd restrictions?

You wrote in the commit message: `nixos/prometheus-libvirt-exporter: fix systemd socket restrictions`.

> If a process belongs to the libvirtd group it can access the libvirtd API. Is there a different way to do this, because without this it doesn't work.

I don't understand this sentence.
