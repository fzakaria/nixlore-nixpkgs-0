From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker_29: 29.2.0 -> 29.2.1, docker: add update script
Date: Wed, 11 Feb 2026 16:30:08 +0000
Message-ID: <489300.rc2794260985@nixpkgs.nixlore.dev>
In-Reply-To: <489300.patch.9c4e44673e43@nixpkgs.nixlore.dev>
References: <489300@nixpkgs.nixlore.dev> <489300.patch.9c4e44673e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489300#discussion_r2794260985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/update.sh b/pkgs/applications/virtualization/docker/update.sh
> @@ -0,0 +1,73 @@
> [...]
> +[[ -z "$ATTR" ]] && { echo "Error: Could not determine docker version"; exit 1; }
> +
> +MAJOR="${ATTR#docker_}"
> +echo "Updating $ATTR (major version: $MAJOR)"
> +
> +# Get current and latest versions
> +CURRENT=$(awk -v a="$ATTR" '$0~a" ="{f=1} f&&/version = "/{match($0,/"[^"]+"/);print substr($0,RSTART+1,RLENGTH-2);exit}' "$DEFAULT_NIX")
> +LATEST=$(curl -s "https://api.github.com/repos/moby/moby/releases" | \

```suggestion
LATEST=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/moby/moby/releases" | \
```
