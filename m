From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Sat, 13 Jun 2026 00:08:57 +0000
Message-ID: <492436.rc3406869343@nixpkgs.nixlore.dev>
In-Reply-To: <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3406869343
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +
> +authentikVersion=
> +clientgoVersion=
> +while getopts "?ha:c:" opt; do
> +  case "$opt" in
> +  a) authentikVersion=$OPTARG;;
> +  c) clientgoVersion=$OPTARG;;
> +  *) show_help; exit 0;;

Using `-h` should have exit code 0.
Using any other option (such as an invalid one) should have exit code 1.
