From: "ToBinio" <ToBinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.16.0 -> 0.18.0
Date: Wed, 30 Sep 2026 10:41:31 +0000
Message-ID: <568512.rc4143676596@nixpkgs.nixlore.dev>
In-Reply-To: <568512.rc4143257413@nixpkgs.nixlore.dev>
References: <568512@nixpkgs.nixlore.dev> <568512.rc4143257413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568512#discussion_r4143676596
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
> @@ -10,20 +10,30 @@
> [...]
> +    NEWT_VERSION=$(go list -m -f '{{.Version}}' github.com/fosrl/newt | sed 's/^v//')
> +    if [ -z "$NEWT_VERSION" ]; then
> +      echo "Failed to extract github.com/fosrl/newt version via go list" >&2
> +      exit 1
> +    fi
> +    ldflags+=" -X github.com/fosrl/cli/internal/version.NewtVersionOverride=$NEWT_VERSION"
> +  '';
> +

> why do we actually need NEWT_VERSION? the CLI doesn't depend on, or use newt, does it?

it kinda does since https://github.com/fosrl/cli/releases#release-0.17.0 
Since as far as i see it now includes a newt instance which one can just start

i dont know how much sense this feature makes with nixos...
so if you want i can just remove it
