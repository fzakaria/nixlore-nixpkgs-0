From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Mon, 04 Aug 2025 10:22:47 +0000
Message-ID: <429553.rc2251058323@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2244821357@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2244821357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2251058323
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -9,12 +9,13 @@
>    options.security.auditd.enable = lib.mkEnableOption "the Linux Audit daemon";
>  
>    config = lib.mkIf config.security.auditd.enable {
> -    boot.kernelParams = [ "audit=1" ];

from the `auditd` docs they do say:

> A boot param of audit=1 should be added to ensure that all processes that run before the audit daemon starts is marked as auditable by the kernel. Not doing that will make a few processes impossible to properly audit.
