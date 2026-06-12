From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Fri, 12 Jun 2026 23:45:53 +0000
Message-ID: <492436.rc3406803420@nixpkgs.nixlore.dev>
In-Reply-To: <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3406803420
X-GitHub-Login: benaryorg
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

Authentik maintains several branches and will occasionally backport changes.
IIRC using *latest* will cause issues when the latest release is an earlier version than the current one (e.g. we're on 1.1.0, but 1.0.2 was just released).
