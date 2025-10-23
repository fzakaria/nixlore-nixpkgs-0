From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Thu, 23 Oct 2025 15:00:08 +0000
Message-ID: <454213.c3437495816@nixpkgs.nixlore.dev>
In-Reply-To: <454213@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#issuecomment-3437495816
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, addendum: It would have to stay at a hardcoded 
```nix
services.nginx.virtualHosts."_" = { 
  listen = [
    {
      addr = cfg.host;
      port = cfg.port;
    }
  ];
  ...
};
```

since this just means: "everything directed at `port` is meant for bento". Again, same behavior as any other service in nixpkgs which comes with its own webserver.
