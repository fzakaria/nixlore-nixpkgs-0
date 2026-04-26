From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: /etc/ssh/authorized_keys.d/%u should be created even if services.openssh.enable = false
Date: Sun, 26 Apr 2026 22:42:08 +0000
Message-ID: <511741.c4323220167@nixpkgs.nixlore.dev>
In-Reply-To: <511741@nixpkgs.nixlore.dev>
References: <511741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511741#issuecomment-4323220167
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we should use `security.pam.services.sudo.sshAgentAuth` or [security.pam.sshAgentAuth.enable](https://search.nixos.org/options?channel=unstable&include_modular_service_options=1&include_nixos_options=1&query=sshagentauth&show=option:security.pam.sshAgentAuth.enable). Also we may want to check that the paths in [security.pam.sshAgentAuth.authorizedKeysFiles](https://search.nixos.org/options?channel=unstable&include_modular_service_options=1&include_nixos_options=1&query=sshagentauth&show=option:security.pam.sshAgentAuth.authorizedKeysFiles) overlap with the authorized_keys.d directories.

I am a fan of something like the second option you proposed, though:

>Alternatively create the /etc/ssh/authorized_keys.d/* files only if at least one of security.pam.services.sudo.sshAgentAuth or services.openssh.enable is true.

Notably, it would not be a breaking change.

Any opinions @philiptaron?
