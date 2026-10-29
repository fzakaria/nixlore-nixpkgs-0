From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Thu, 29 Oct 2026 15:53:49 +0000
Message-ID: <575835.rc4414634112@nixpkgs.nixlore.dev>
In-Reply-To: <575835.patch.bad002042222@nixpkgs.nixlore.dev>
References: <575835@nixpkgs.nixlore.dev> <575835.patch.bad002042222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835#discussion_r4414634112
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/bsull-console-datasource/default.nix
> @@ -2,12 +2,10 @@
>  
>  grafanaPlugin {
>    pname = "bsull-console-datasource";
> -  version = "1.0.1";
> -  zipHash = "sha256-V6D/VIdwwQvG21nVMXD/xF86Uy8WRecL2RjyDTZr1wQ=";
> +  inherit (lib.importTOML ./sources.toml) version packages;

TBH, I'd be tempted to have this opened directly by grafanaPlugin (e.g. reference this as `lockFile` or similar), but this is a strict improvement, so let's go with this for now.
