From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add setting openFirewall
Date: Sat, 29 Nov 2025 01:02:31 +0000
Message-ID: <464984.c3590766643@nixpkgs.nixlore.dev>
In-Reply-To: <464984@nixpkgs.nixlore.dev>
References: <464984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464984#issuecomment-3590766643
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would try to make this more universal. Because you can bind different components to different ports. As an example, my config looks like this:

```
[web]
bind to=127.0.0.1:19999=badges|dashboard|management|netdata.conf|registry 100.123.123.92:19996=streaming
```

A possible solution would be to read which ports are used, in my case `19999` and `19996`. 

More info [here](https://learn.netdata.cloud/docs/netdata-agent/configuration/securing-agents/web-server-reference#examples).
