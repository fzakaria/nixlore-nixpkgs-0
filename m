From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 02:54:41 +0000
Message-ID: <440251.rc2342813112@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342488361@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342488361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342813112
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tpm2.nix b/nixos/tests/tpm2.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +      security.tpm2 = {
> +        enable = true;
> +        pkcs11.enable = true;
> +        abrmd.enable = true;
> +        tctiEnvironment.enable = true;
> +        tctiEnvironment.interface = "tabrmd";
> +        fapi.ekCertLess = true;

Not sure. There's some code in nixos/tests/tpm-ek/default.nix that seems like it generates an EK and an EK cert and we could use a similar approach. But I wasn't sure if I should try to share code with that test or not, and if so how. And also I'm not sure if it would do any good for the purposes of the fapi / tss2 cli to have a cert signed by a key that's not a real CA. I don't know if we can configure trusted CAs in the tpm2 software.
