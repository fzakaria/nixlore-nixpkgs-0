From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Tue, 28 Apr 2026 09:01:04 +0000
Message-ID: <512297.c4333799945@nixpkgs.nixlore.dev>
In-Reply-To: <512297@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#issuecomment-4333799945
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps you mean like a `meta.doc` documentation file?

I was more thinking about adding a section to the NixOS manual that you can read at https://nixos.org/nixos/manual/
It's as simple as adding a Markdown file next to the module. You can look at this that I contributed some time ago:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/c2fmzq-server.md  
https://nixos.org/manual/nixos/stable/#module-services-c2fmzq  

> I can add a test for config generation and that the service starts up and doesn't crash, but I don't know how I would test the actual functionality of DPI bypassing.

I think basic functionality is enough. Just check whether config and services are generated and started correctly and whether firewall rules are established.

Another thing that came to my mind, could you please look into service hardening? That is, inspect the output of
```
systemd-analyze security nfqws2@.service
```
and add as many of the suggested options that keep the service intact.
