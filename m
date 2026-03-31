From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-libvirt-exporter: refactor
Date: Tue, 31 Mar 2026 12:27:09 +0000
Message-ID: <478425.rc3015573430@nixpkgs.nixlore.dev>
In-Reply-To: <478425.rc3006150157@nixpkgs.nixlore.dev>
References: <478425@nixpkgs.nixlore.dev> <478425.rc3006150157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478425#discussion_r3015573430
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

> Should I break this up into a third commit or change the commit message?

Yes please, in general it helps for reviewers that it is clear the reasoning behind every change and not mix changes like this. Note also my previous comment regarding commit separation.
