From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Tue, 17 Feb 2026 20:18:33 +0000
Message-ID: <489368.rc2818894225@nixpkgs.nixlore.dev>
In-Reply-To: <489368.patch.29c30249c30e@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev> <489368.patch.29c30249c30e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#discussion_r2818894225
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -197,9 +207,8 @@ in
>            RuntimeDirectoryMode = "0750";
>  
>            # Hardening
> -
> -          # chroot into the runtime directory
> -          RootDirectory = "%t/aesmd";
> +          # # chroot prevents the setup from locating the aesmd DynamicUser

Could we capture the explanation from https://github.com/NixOS/nixpkgs/pull/420079#discussion_r2792223166 in a comment here? Also, remove the double `#`.
```suggestion
          # chroot prevents the setup from locating the aesmd DynamicUser
```
