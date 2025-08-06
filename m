From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 06 Aug 2025 18:50:38 +0000
Message-ID: <429553.rc2258003269@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2244821357@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2244821357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2258003269
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -9,12 +9,13 @@
>    options.security.auditd.enable = lib.mkEnableOption "the Linux Audit daemon";
>  
>    config = lib.mkIf config.security.auditd.enable {
> -    boot.kernelParams = [ "audit=1" ];

> our audit module is only there for rules. And you can enable audit(d) without adding any rules.

No, our audit module enables the audit subsystem in the kernel right now (via the `-e` rule). This is what our test shows. Enabling just the audit daemon does not enable the audit subsystem (because of the `-s nochange`, see https://man.archlinux.org/man/auditd.8.en#s=).

IMO the audit module is there to  (a) enable the audit subsystem and (b) load the rules. You can then use whatever audit daemon you like (go-audit, auditd, etc.). That's why I also think this module should set the kernelParam.

The auditd module needs the audit module (to enable the audit subsystem) to receive any audit logs from the kernel.

We shouldn't couple enabling the audit subsystem direclty to the daemon used.
