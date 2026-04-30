From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Thu, 30 Apr 2026 01:33:12 +0000
Message-ID: <513847.c4348933444@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4348933444
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently on mobile, but this looks a lot like `mount -o noexec` because of systemd id-mapped directories (inside the namespace of `openbao.service`) implied by `DynamicUser=true`.
> 
> In which case we may want to consider a PR for this after-all.
> 
> For now, and assuming I am not mistaken, you should be able to work around this issue by setting
> 
> systemd.services.openbao.serviceConfig.ExecPaths = [ "/var/lib/openbao" ];
> 
> in your config.

Yes I thought so, and I think all of *Directory variants are all mounted noexec. So adding `/var/lib/openbao` and `/var/lib/private/openbao` to `ExecPath` do not work.
*sigh* I believe putting the directory into impermanence persistence directory could work, but how do I set up that directory's ownership and permission, so it's private to bao and can be used via `ReadWritePath=` and `ExecPath=`?

> As for your patch: `/var/lib/openbao` is a symlink to `/var/lib/private/openbao`, also because of `DynamicUser=true`.
>
> Meaning with `plugin_directory = "/var/lib/openbao/plugins";`, OpenBao extracts the plugin to `/var/lib/openbao/plugins` without issue. But then, when it tries to load the same plugin, it follows the symlink, as a safety check, and arrives at `/var/lib/private/openbao/plugins/$whatever`, which is outside of `/var/lib/openbao/plugins`.
> 
> You should be able to fix this without a patch by simply setting `plugin_directory` to `/var/lib/private/openbao/plugins`.

I can confirm that works. But still blocking me because the issue above.
