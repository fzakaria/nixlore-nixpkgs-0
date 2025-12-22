From: "benjamindoron" <benjamindoron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 22 Dec 2025 19:51:33 +0000
Message-ID: <446307.c3683942934@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3683942934
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7

> > Oh, I see. With `services.crowdsec.settings.general.api.client.credentials_path` not overridden, or set to a path that doesn't exist, that happens during setup.
> 
> May I ask what you mean? 👀

I had been setting `services.crowdsec.settings.general.api.client.credentials_path` to a file that only contained `url`, and so the service failed to start because logins would be rejected. I found https://github.com/NixOS/nixpkgs/pull/446307/files#diff-4f365c8f6bd5602ec89bacfbee562186a3b123a3c1f056d4b62b1a5c9cc71c4bR428 afterwards. This is working fine, I just didn't see it at first, and customised options when they didn't need be. I'm assuming these options are present for when there are multiple installations of CrowdSec, and only one local server. 

> > Instead of calling sudo to run cscli, thoughts on giving it a wrapper? This would allow other users to interface with the server though.
> 
> I'm only aware of `sudo` 👀 Could you please give me something like an example? What kind of wrapper would you like to see?

When a wrapper is set with https://search.nixos.org/options?channel=25.11&show=security.wrappers&query=security.wrappers, NixOS will create a small binary that passes whatever privileges we configure to the final binary. We can make `cscli` automatically `sudo` itself to root by creating a wrapper that's owned by root and has `setuid = true;`. However, the downside is that then any user can use cscli, while at the moment, only users in the "wheel" group can.
