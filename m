From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 06 Aug 2025 11:18:43 +0000
Message-ID: <429553.rc2256833727@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2244821357@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2244821357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2256833727
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -9,12 +9,13 @@
>    options.security.auditd.enable = lib.mkEnableOption "the Linux Audit daemon";
>  
>    config = lib.mkIf config.security.auditd.enable {
> -    boot.kernelParams = [ "audit=1" ];

iirc you can attach audit to existing processes using `auditctl` later, but only if those processes were started either after auditd or with the kernel flag. Which would mean that is entirely independent of our rule-loading module.
I might be mistaken, i have some reading to do to get this right.
