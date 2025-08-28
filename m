From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.mailutils: fix build
Date: Thu, 28 Aug 2025 13:35:34 +0000
Message-ID: <436206.rc2307443421@nixpkgs.nixlore.dev>
In-Reply-To: <436206.patch.0a55526134f3@nixpkgs.nixlore.dev>
References: <436206@nixpkgs.nixlore.dev> <436206.patch.0a55526134f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436206#discussion_r2307443421
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch b/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
> @@ -31,7 +31,7 @@ index 930861d8a..3b67844d2 100644
>   }
>   
>   set POP3D_ETC_DIR "$MU_DATA_DIR/etc"
> -+set MU_PASSWD_HASH [exec mkpasswd --method=yescrypt guessme]
> ++set MU_PASSWD_HASH [exec mkpasswd -m yescrypt guessme]

It supports long options on glibc but not musl?
