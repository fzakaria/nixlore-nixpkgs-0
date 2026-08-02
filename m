From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 02 Aug 2026 00:04:03 +0000
Message-ID: <508608.rc3696970841@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3696970841
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn-subids.nix b/nixos/tests/userborn-subids.nix
> @@ -0,0 +1,166 @@
> [...]
> +        (bstart, bcount), = subuid["bob"]
> +        for owner, ranges in subuid.items():
> +            if owner == "bob":
> +                continue
> +            for r in ranges:
> +                assert not overlaps((bstart, bcount), r), f"bob overlaps {owner}"
> +
> +    with subtest("legacy auto-subuid-map is imported once"):

This belongs in the userborn-migration test.
