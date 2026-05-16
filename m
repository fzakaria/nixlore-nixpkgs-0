From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:14 +0000
Message-ID: <520875.rc3252774710@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774710
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/job-images.nix b/nixos/tests/gitlab/runner/podman-runner/job-images.nix
> @@ -0,0 +1,263 @@
> [...]
> +      #   and overmounting.
> +      #   Podman Error: creating temporary passwd file for container ...
> +      #          container open /var/lib/containers/storage/overlay/.../merged/nix/#        store/h95gjpn0n006pp5s9dkpdin386jbpv4p-basic-root-files/etc/group:
> +      #          no such file or directory
> +      # - We need to allow modification of nix config for cachix as
> +      #   otherwise it is linked to the read only file in the store.
> +      filesToMakeWritable=(
> +        "etc/passwd" "etc/group" "etc/nsswitch",

Bash array elements are separated by whitespace, not commas. The trailing commas on these lines make the array contain literal strings `etc/passwd`, `etc/group`, `etc/nsswitch,` (with a comma) and `etc/nix/nix.conf`. The `etc/nsswitch,` entry will not match any file and the loop will silently skip making `etc/nsswitch.conf` writable (note also that `etc/nsswitch` is missing the `.conf` suffix).
