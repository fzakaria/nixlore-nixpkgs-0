From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Fri, 11 Sep 2026 07:29:12 +0000
Message-ID: <539076.rc3986861395@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3983232191@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3983232191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3986861395
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -298,6 +375,16 @@ in
>            check_permissions(builtin, cert, "acme")
>            check_permissions(builtin, cert2, "acme")
>  
> +      with subtest("Remove an existing cert domain"):
> +          builtin.succeed("systemctl stop renew-triggered.target")

Yes. While extending this test, I found three edge cases where lego's exact-domain comparison was not stable: a secondary IDN, a duplicate configured identifier, and a noncanonical IPv6 spelling. The updated code handles all three cases and verifies that a second run without changes reaches lego's `Skip renewal:` path. `domainhash.txt` remains unnecessary.
