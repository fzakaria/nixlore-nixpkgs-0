From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Fri, 13 Mar 2026 03:08:51 +0000
Message-ID: <481855.rc2928760738@nixpkgs.nixlore.dev>
In-Reply-To: <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r2928760738
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh b/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh
> @@ -0,0 +1,177 @@
> [...]
> +          declare output
> +          for output in $(getAllOutputNames); do
> +              declare unit
> +              for unit in "${!output}"/{etc,lib}/systemd/system/*.{service,socket,device,mount,automount,swap,target,path,timer,snapshot,slice,scope}; do
> +                  printf "%s\0" "$unit"
> +              done
> +              declare override
> +              for override in "${!output}"/{etc,lib}/systemd/system/*.{service,socket,device,mount,automount,swap,target,path,timer,snapshot,slice,scope}.d/*; do

Such syntax implies that all the matched paths would never contain space characters.

Are we certain that no white spaces appears in these files?
