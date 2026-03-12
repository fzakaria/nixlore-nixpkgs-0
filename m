From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Thu, 12 Mar 2026 19:19:06 +0000
Message-ID: <481855.rc2926837935@nixpkgs.nixlore.dev>
In-Reply-To: <481855.rc2707993161@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.rc2707993161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r2926837935
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh b/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh
> @@ -0,0 +1,165 @@
> [...]
> +            for override in "${!output}"/{etc,lib}/systemd/system/*.{service,socket,device,mount,automount,swap,target,path,timer,snapshot,slice,scope}.d/*; do
> +                unitsToCheck+=("$override")
> +            done
> +        done
> +    fi
> +
> +    if [[ -n "${systemdVerifyExtraUnits-}" ]]; then
> +        for p in $systemdVerifyExtraUnits; do

Best way is to do something like:
```bash
local -a SomeArgArray=()
concatTo SomeArgArray SomeArg

for p in "${SomeArgArray[@]}"; do
  echo "$p"
done
```
`concatTo` will handle both cases.
