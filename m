From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: adding assertion for use of googleAuthenticator
Date: Sun, 08 Feb 2026 20:17:11 +0000
Message-ID: <483040.rc2779789884@nixpkgs.nixlore.dev>
In-Reply-To: <483040.rc2768256043@nixpkgs.nixlore.dev>
References: <483040@nixpkgs.nixlore.dev> <483040.rc2768256043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483040#discussion_r2779789884
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2229,6 +2229,16 @@ in
>  
>    config = {
>      assertions = [
> +      {
> +        assertion =
> +          (config.security.pam.services.sshd.googleAuthenticator.enable or false)

I briefly tried this out and it seems like at least on CI this is not the case, maybe that's why I formulated it like this back then. I suspect this might be because it's done via `submodule` and without any sshd configuration it will end up being empty. But I must admit, I haven't used submodule options a lot, so I might be misguided here. For now reverted back.

```
       >        … while evaluating the attribute 'assertion'
       >          at /nix/store/ixgbmcinqpr16g5cplf161hqpjax4pb2-source/nixos/modules/security/pam.nix:2283:9:
       >          2282|       {
       >          2283|         assertion =
       >              |         ^
       >          2284|           config.security.pam.services.sshd.googleAuthenticator.enable
       >
       >        … in the left operand of the IMPL (->) operator
       >          at /nix/store/ixgbmcinqpr16g5cplf161hqpjax4pb2-source/nixos/modules/security/pam.nix:2285:11:
       >          2284|           config.security.pam.services.sshd.googleAuthenticator.enable
       >          2285|           -> (config.services.openssh.settings.PasswordAuthentication != false);
       >              |           ^
       >          2286|         message = ''
       >
       >        error: attribute 'sshd' missing
       >        at /nix/store/ixgbmcinqpr16g5cplf161hqpjax4pb2-source/nixos/modules/security/pam.nix:2284:11:
       >          2283|         assertion =
       >          2284|           config.security.pam.services.sshd.googleAuthenticator.enable
       >              |           ^
       >          2285|           -> (config.services.openssh.settings.PasswordAuthentication != false);
       > Command exited with non-zero status 1
