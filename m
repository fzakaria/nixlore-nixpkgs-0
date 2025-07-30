From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:24:01 +0000
Message-ID: <429553.rc2242881640@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.50243c5d78d5@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.50243c5d78d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2242881640
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -9,35 +9,42 @@
> [...]
> -      description = "Linux Audit daemon";
> +      description = "Security Audit Logging Service";
>        documentation = [ "man:auditd(8)" ];
>        wantedBy = [ "sysinit.target" ];
> -      after = [
> -        "local-fs.target"
> -        "systemd-tmpfiles-setup.service"
> -      ];

reverting this remove fixes the `/var/run` issues.
Alternatively `audit` would need a patch to use `/run` directly instead of relying on the `/var/run` symlink which is set up by tmpfiles.
