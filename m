From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: change onedrive-launcher target to network-online
Date: Mon, 12 Jan 2026 20:50:40 +0000
Message-ID: <478557.c3740434896@nixpkgs.nixlore.dev>
In-Reply-To: <478557@nixpkgs.nixlore.dev>
References: <478557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478557#issuecomment-3740434896
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `network-online.target` is a system target, not a user target:
> 
> ```shell
> $ systemctl status --user network-online.target
> Unit network-online.target could not be found.
> 
> $ systemctl status network-online.target       
> ● network-online.target - Network is Online
> ```
> 
> So effectively, this change makes the service not start.

Oh wow no idea how i missed this sorry. I think this was still working due to how I had overridden the module locally with this change. Seems this is what happens when I submit a patch at 11PM...

I'll look into another solution, closing this in the meantime. Thanks
