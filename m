From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 07 Oct 2026 07:33:55 +0000
Message-ID: <479909.rc4204251191@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r4204251191
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
> +              Requires = "ssh-tpm-agent.socket";
> +            };
> +
> +            serviceConfig = {
> +              Environment = "SSH_AUTH_SOCK=%t/ssh-tpm-agent.sock";
> +              ExecStart =
> +                "${cfg.package}/bin/ssh-tpm-agent -d" + lib.optionalString proxy-set " -A %t/${cfg.userProxyPath}";

I think this introduces the possibility for users to break sshd.

AFAIK, `ssh-tpm-agent` accesses `/dev/tpmrm0` directly, which requires being a member of `tss`.

TPMs have their own authorisation policy, but AFAICT ssh-tpm-agent requires running in the owner hierarchy, which amongst other things, has the capability to change the auth policy of the owner hierarchy, which could break other TPM users.

Practically, this means any user in `tss` could prevent sshd's ssh-tpm-agent from using the TPM, and block remote access.

To mitigate this risk, for each user who wants an ssh-tpm-agent, we could create a sidecar ssh-tpm-agent user (`ssh-tpm-agent-alice`), who was a member of `tss`, and exposed its socket to the user via file ACLs. This pattern could also be used to address the "ssh-tpm-agent running as root" risk I mentioned in the other comment.
