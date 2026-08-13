From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 20:31:27 +0000
Message-ID: <479909.rc3778879701@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752035192@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752035192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3778879701
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ssh-tpm-agent.nix b/nixos/tests/ssh-tpm-agent.nix
> @@ -0,0 +1,38 @@
> [...]
> +      machine.succeed("ls /var/tmp/ssh-tpm-agent.sock")
> +
> +      # Test if the keys are created by the ssh-tpm-genkeys service
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_ecdsa_key.tpm")
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_ecdsa_key.pub")
> +
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_rsa_key.tpm")
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_rsa_key.pub")

I seem to run into an issue here pretty weird :
```python
machine # RuntimeError: Could not execute tpm2_unseal:
machine # ** (process:886): WARNING **: 20:30:17.029: Failed to create connection with service: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
machine # ERROR:tcti:src/tss2-tcti/tctildr-dl.c:159:tcti_from_file() Could not initialize TCTI file: libtss2-tcti-tabrmd.so.0
machine # WARNING:esys:src/tss2-esys/api/Esys_Unseal.c:295:Esys_Unseal_Finish() Received TPM Error
machine # ERROR:esys:src/tss2-esys/api/Esys_Unseal.c:98:Esys_Unseal() Esys Finish ErrorCode (0x0000098e)
machine # ERROR: Esys_Unseal(0x98E) - tpm:session(1):the authorization HMAC check failed and DA counter incremented
machine # ERROR: Unable to run /nix/store/w1xs6i0k6mdl70x7yjf359a77yc0ry93-tpm2-tools-5.8/bin/tpm2_unseal
machine # 
machine: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 22, in <module>
!!!     machine.succeed("tpm2_ptool addkey --algorithm ecc256 --label sshtok \
!!! 
!!! RequestedAssertionFailed: command `tpm2_ptool addkey --algorithm ecc256 --label sshtok --key-label testkey --userpin=000` failed (exit code 1)
cleanup
```
