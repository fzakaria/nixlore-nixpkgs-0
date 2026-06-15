From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 15 Jun 2026 13:00:15 +0000
Message-ID: <492436.rc3413631148@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406803420@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406803420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3413631148
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +root="$(dirname "$(readlink -f "$0")")"
> +json="$root/source.json"
> +fake="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
> +
> +if [[ -n "$authentikVersion" ]]; then
> +  authentikTag="version/$authentikVersion"
> +else
> +  authentikTag="$(curl -fsS https://api.github.com/repos/goauthentik/authentik/releases/latest | jq -r '.tag_name')"

Good point. In the new branch, I changed the version selection to 

```bash
  # fetch all recent releases, filter out rc's and other possibly unstable tags and use the highest version
  authentikTag="$(curl -fsS https://api.github.com/repos/goauthentik/authentik/releases \
    | jq -r '.[] | .tag_name' \
    | rg '[0-9]{4}\.[0-9]{1,2}\.[0-9]+$' \
    | sort -V | tail -n1)"
```
