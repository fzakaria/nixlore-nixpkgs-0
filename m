From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Sun, 06 Dec 2026 02:14:17 +0000
Message-ID: <597441.rc4814611221@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.d5a22992f29d@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.d5a22992f29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4814611221
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -447,8 +483,8 @@ in
>  
>        with subtest("Check account hashing compatibility with pre-24.05 settings"):
>            builtin.succeed("systemctl stop renew-triggered.target")
> -          switch_to(builtin, "legacy_account_hash"
> -          )
> +          # Switching will fail, as acme-account-....service fails without internet.
> +          switch_to(builtin, "legacy_account_hash", fail=True)

This specific test might be redundant now since we are explicitly changing the account hash. This test was to ensure we didn't accidentally change the hash in 24.11+
