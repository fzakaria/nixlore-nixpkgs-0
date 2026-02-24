From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modular services: porting legacy modules consisting of multiple services
Date: Tue, 24 Feb 2026 15:16:23 +0000
Message-ID: <490688.c3952835703@nixpkgs.nixlore.dev>
In-Reply-To: <490688@nixpkgs.nixlore.dev>
References: <490688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490688#issuecomment-3952835703
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one simple idea might be to request external modules like:

```nix
# a modular service gets a metadata thing like this
serviceRequests = {
  # match name as used in service equivalent like services.postgresql
  postgresql = {
    # let's say we may make multiple (instance?) requests, and this is one
    default = {
      # match the structure of services.postgresql
      ensureDatabases = {
        # ...
      };
    };
  };
};
```

the idea would be that this in itself would not yet do anything, instead exposing relevant info to the service consumer so that they might load such requested services as desired (same environment, different environment, ...).
