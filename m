From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:51:15 +0000
Message-ID: <429553.rc2242981059@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.774f6ed20342@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.774f6ed20342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2242981059
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/audit.nix b/nixos/modules/security/audit.nix
> @@ -6,51 +6,21 @@
> [...]
> +  # The order of the fixed rules is determined by augenrules(8)
> +  rules = pkgs.writeTextDir "audit.rules" ''
> +    -D
> +    -b ${toString cfg.backlogLimit}
> +    -f ${toString failureModes.${cfg.failureMode}}
> +    -r ${toString cfg.rateLimit}
> +    ${lib.concatLines cfg.rules}
> +    -e ${if cfg.enable == "lock" then "2" else "1"}

Can we get a test for audit rules actually loading and triggering, and rules being cleaned up if the service stops?
E.g. `-a always,exit -F -S exit_group -F exe=${lib.getExe pkgs.hello} -k nixos-test`, run `hello` in the test then search the audit log for the `nixos-test` log entry key? I'd feel much more confident if this module would be tested too, not just the `auditd` part.
