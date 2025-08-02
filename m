From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 19:52:27 +0000
Message-ID: <430436.rc2249374550@nixpkgs.nixlore.dev>
In-Reply-To: <430436.r3081211041@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.r3081211041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249374550
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/default.nix b/pkgs/servers/etcd/3_6/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  etcdServerVendorHash = "sha256-kgbCT1JxI98W89veCItB7ZfW4d9D3/Ip3tOuFKEX9v4=";
> +  etcdUtlVendorHash = "sha256-350oHxfu5K9gXWT98+ZfPzCBW+sNs/nbrq1Se/YJfoo=";
> +  etcdCtlVendorHash = "sha256-kTH+s/SY+xwo6kt6iPJ7XDhin0jPk0FBr0eOe/717bE=";
> +
> +  src = fetchFromGitHub {
> +    owner = "etcd-io";
> +    repo = "etcd";
> +    rev = "v${version}";

I know this is mostly useless bikeshedding, but it enforces that it is *actually* a tag and not any other commit-ish like a branch

```suggestion
    tag = "v${version}";
```
