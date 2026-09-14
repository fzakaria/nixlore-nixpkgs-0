From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Mon, 14 Sep 2026 18:12:57 +0000
Message-ID: <481855.rc4008150793@nixpkgs.nixlore.dev>
In-Reply-To: <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r4008150793
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh b/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh
> @@ -0,0 +1,180 @@
> [...]
> +            declare systemdAnalayzeStderr="$('@bwrap@' "${bwrapFlags[@]}" '@systemdanalyze@' verify --man=no --recursive-errors=no "$unit" 2>&1 1>/dev/null)"
> +            declare exitCode="$?"
> +            set -e
> +
> +            declare isError=false
> +            declare line
> +            while IFS= read -r line; do
> +                if [[ $line =~ ^.*Unknown\ key\ \'([^\']+)\'\ in\ section\ \[([^\]]+)\],\ ignoring\.?$ ]]; then

I think this kind of stderr parsing is problematic. We've had this kind of stuff before in other contexts and the message inevitably ends up changing and breaking it. If we want to upgrade warnings to errors, I think we need something upstream for that; i.e. we should submit a PR upstream to add structured JSON output for us to parse or CLI flags to get the behavior we want out the box, or something.
