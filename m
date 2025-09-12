From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 03:06:25 +0000
Message-ID: <440251.rc2342823726@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342488475@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342488475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342823726
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tpm2.nix b/nixos/tests/tpm2.nix
> @@ -0,0 +1,74 @@
> [...]
> +      security.sudo.wheelNeedsPassword = false;
> +
> +      security.tpm2 = {
> +        enable = true;
> +        pkcs11.enable = true;
> +        abrmd.enable = true;
> +        tctiEnvironment.enable = true;
> +        tctiEnvironment.interface = "tabrmd";

`pkcs11.enable = true;` causes the pkcs11 package to get added to systemPackages. Not actually necessary for the test, but probably a common configuration (needed for a tpm-protected SSH key).
`abrmd.enable = true;` causes the tpm2-abrmd program to run as a systemd service. It's a user-space resource manager. It exposes a TCTI over DBUS and lets multiple users use the TPM at the same time. (At the hardware level, the TPM is stateful, so multiple simultaneous users would interfere with each other. The resource manager essentially tracks the state of multiple users and loads and unloads it as needed on the real tpm.)
`tctiEnvironment.enable = true;` and `tctiEnvironment.interface = "tabrmd";` causes the `TPM2TOOLS_TCTI` and `TPM2_PKCS11_TCTI` environment variables to be set to the value `tabrmd:bus_name=com.intel.tss2.Tabrmd` for all users. In other words, configuring all users to use the user space resource manager by default.
