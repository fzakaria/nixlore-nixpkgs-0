From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 06 Aug 2025 11:12:32 +0000
Message-ID: <429553.rc2256821207@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2244821357@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2244821357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2256821207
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

huh? No that makes little sense. `auditd` is there for the userspace auditing, our `audit` module is *only* there for rules. And you can enable audit(d) without adding any rules.
