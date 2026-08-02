From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Sun, 02 Aug 2026 00:04:37 +0000
Message-ID: <508608.rc3696971593@nixpkgs.nixlore.dev>
In-Reply-To: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3696971593
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn-subids.nix b/nixos/tests/userborn-subids.nix
> @@ -0,0 +1,166 @@
> [...]
> +        # carol's range only exists in the legacy auto-subuid-map and must
> +        # be reused.
> +        with-carol.configuration = {
> +          users.users.carol.isNormalUser = true;
> +        };
> +
> +        # The migration service must be removable from the closure.
> +        without-import.configuration = {

Please move all the migration stuff to the userborn-migration test. We can then just delete it when the migration is completed.
