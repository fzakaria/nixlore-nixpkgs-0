From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Thu, 23 Jul 2026 12:38:58 +0000
Message-ID: <481855.rc3638124724@nixpkgs.nixlore.dev>
In-Reply-To: <481855.rc2928760738@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.rc2928760738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r3638124724
X-GitHub-Login: h7x4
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

In these locations, yes. The only non-quoted part is the glob before the unit file suffixes, and the systemd docs specify that space is not part of a valid unit file name: https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Description

I disabled field splitting for both here and user-provided paths (which might have spaces) so that systemd-verify can give a nicer error message. Also added a case to the test.
