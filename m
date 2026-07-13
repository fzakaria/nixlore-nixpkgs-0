From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 13 Jul 2026 10:27:48 +0000
Message-ID: <487367.c4956979295@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-4956979295
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate. But thank you very much for your initial effort, I really appreciate it! I probably won't have the time to become the lone maintainer of the netbird module, especially because it's pre-1.0 and moving pretty fast right now.

Still here are some notes that might be helpful:
- For mutually exclusive options we might want to use a [lib.types.attrTag](https://nixos.org/manual/nixos/unstable/#sec-option-types-sums) instead of enable options. For example instead of using `options.services.netbird.server.relay.enableNginx` we would use `options.services.netbird.server.relay.webserver.nginx`, `options.services.netbird.server.relay.webserver.traefik`, ...
This way it's even possible to pass additional options for the different webservers.  
This also applies to the IdP and TURN/relay config.  
See [services.misskey.reverseProxy.webserver](https://search.nixos.org/options?channel=26.05&query=misskey+reverseProxy#show=option%253Aservices.misskey.reverseProxy.webserver) for an example of `lib.types.attrTag`.
- It might make sense to implement this as an [experimental NixOS Modular Service](https://nixos.org/manual/nixos/stable/#modular-services) as it would allow for composition of the different services. This composition pattern would allow to "easily" [scale the deployment across multiple hosts](https://docs.netbird.io/selfhosted/maintenance/scaling/scaling-your-self-hosted-deployment)
