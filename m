From: "jmholla" <jmholla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: expand subuid/subgid ranges to fix UID allocation errors
Date: Sat, 20 Sep 2025 03:04:46 +0000
Message-ID: <444073.rc2365101797@nixpkgs.nixlore.dev>
In-Reply-To: <444073.rc2361001977@nixpkgs.nixlore.dev>
References: <444073@nixpkgs.nixlore.dev> <444073.rc2361001977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444073#discussion_r2365101797
X-GitHub-Login: jmholla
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
> +    # The upper bound of 29000 users comes is derived from limits in

Good catch. I reworked this comment a few times. I removed "comes" in my latest change which should clear up the verbiage. Thanks!
