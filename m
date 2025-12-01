From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: expand subuid/subgid ranges to fix UID allocation errors
Date: Mon, 01 Dec 2025 22:16:46 +0000
Message-ID: <444073.rc2578915442@nixpkgs.nixlore.dev>
In-Reply-To: <444073.patch.8411cc5e1680@nixpkgs.nixlore.dev>
References: <444073@nixpkgs.nixlore.dev> <444073.patch.8411cc5e1680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444073#discussion_r2578915442
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -334,8 +334,11 @@ sub parseUser {
>  sub allocSubUid {
>      my ($name, @rest) = @_;
>  
> -    # TODO: No upper bounds?
> -    my ($min, $max, $delta) = (100000, 100000 + 100 * 65536, 65536);
> +    # The upper bound of 29000 users is derived from limits in
> +    # nixos/modules/programs/shadow.nix which allocates the UID ranges
> +    # 1000-29999 for regular users. System users are not allocated

I'm confused by 29999 in the comment versus 29000 in the code. Is it just because we're rounding down to a multiple of 65536? If so, let's make that part of the comment too.
