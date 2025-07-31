From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Thu, 31 Jul 2025 09:14:32 +0000
Message-ID: <429553.rc2244821357@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.50243c5d78d5@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.50243c5d78d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2244821357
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

This might need a release note? Not sure.   I am a little bit out of the loop what the kernel param does. I assume it causes the audit subsystem to start before userspace even starts up. Does it buffer the events?
