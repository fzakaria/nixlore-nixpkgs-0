From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Thu, 10 Sep 2026 20:32:07 +0000
Message-ID: <539076.rc3983232191@nixpkgs.nixlore.dev>
In-Reply-To: <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3983232191
X-GitHub-Login: m1cr0man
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

Ok this is great - so domainhash.txt is not required anymore.
