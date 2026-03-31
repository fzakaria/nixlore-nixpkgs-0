From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-libvirt-exporter: refactor
Date: Tue, 31 Mar 2026 11:08:39 +0000
Message-ID: <478425.rc3015176822@nixpkgs.nixlore.dev>
In-Reply-To: <478425.rc3006150157@nixpkgs.nixlore.dev>
References: <478425@nixpkgs.nixlore.dev> <478425.rc3006150157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478425#discussion_r3015176822
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -327,6 +323,7 @@ let
>            description = "Prometheus ${name} exporter service user";
>            isSystemUser = true;
>            inherit (conf) group;
> +          extraGroups = mkIf (name == "libvirt") [ "libvirtd" ];

Ah I see. There were restrictions on the type of sockets allowed in the service file for this unit which I removed. This change isn't related to systemd unit file restrictions on socket types.

> I don't understand this sentence.

Seemed straightforward to me. This change adds the libvirtd group to the executing exporter process so that it may talk to the libvirtd socket. Should I break this up into a third commit or change the commit message?
