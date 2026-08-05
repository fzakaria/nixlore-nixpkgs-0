From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Wed, 05 Aug 2026 17:17:39 +0000
Message-ID: <524904.rc3722595653@nixpkgs.nixlore.dev>
In-Reply-To: <524904.rc3719095249@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev> <524904.rc3719095249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#discussion_r3722595653
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2551,7 +2551,7 @@ in
>  
>      security.wrappers = {
>        unix_chkpwd = {
> -        setuid = true;
> +        capabilities = "cap_dac_read_search,cap_audit_write=ep";
>          owner = "root";
>          group = "root";

> we would have to install `/etc/shadow` with permissions and ownership `-r(w)-r----- root shadow` instead

While writing the automated test I promised, I discovered that the legacy `update-users-groups.pl` *does* install `/etc/shadow` with those permissions, but userborn doesn't.  I don't feel like digging through systemd's source code to figure out what systemd-sysusers does.  Regardless, until `/etc/shadow` is *consistently* installed mode 0640 ownership `root:shadow`, we can't make unix_chkpwd be setgid shadow.  And maybe, given that it's the *old* user database generator that does it that way, there was a decision taken at some point to move *away* from that setup? I don't know and I do not have the spare capacity to find out.
