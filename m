From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: 2.4.2 -> 2.4.5
Date: Mon, 12 Oct 2026 21:13:04 +0000
Message-ID: <573332.c6132702380@nixpkgs.nixlore.dev>
In-Reply-To: <573332@nixpkgs.nixlore.dev>
References: <573332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573332#issuecomment-6132702380
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, is there a reason why the `update.sh` script is not added into `passthru.updateScript`?
> 
> not sure, let's add it, I guess

The btcpayserver's `update.sh` script tries to firstly update the `nbxplorer`, then the `btcpayserver`.

```
echo "Updating nbxplorer"
../../nb/nbxplorer/update.sh
echo
echo "Updating btcpayserver"
../../nb/nbxplorer/util/update-common.sh btcpayserver deps.nix
```
The update of `nbxplorer` to `2.6.19` currently fails (tag&commit not signed by Nicolas - https://github.com/NixOS/nixpkgs/pull/571865#issue-5768427813)

I know these packages are closely related, but I'm not sure if it's a good idea to update them both at the same time. I think we should keep only the btcpayserver update there.

> 
> > TW: Does it make sense to remove @erikarvstedt from maintainers? He seems to be completely inactive for many months now :(.
> 
> let's do this in a separate PR

Will do.

**EDIT**: follow-up https://github.com/NixOS/nixpkgs/pull/573380
