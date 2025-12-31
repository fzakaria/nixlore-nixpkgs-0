From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-store: init at 2.20.61; sub-store-frontend: init at 2.15.85
Date: Wed, 31 Dec 2025 10:02:51 +0000
Message-ID: <472396.c3701878474@nixpkgs.nixlore.dev>
In-Reply-To: <472396@nixpkgs.nixlore.dev>
References: <472396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472396#issuecomment-3701878474
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any instructions on how these two packages could be tested together?

I wrote a systemd service for localhost.

``` nix
  # REF: https://surge.tel/08/2930
  # FRONTEND: http://127.0.0.1:3001
  systemd.services.sub-store = {
    enable = lib.mkDefault false;
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    environment = {
      SUB_STORE_DATA_BASE_PATH = "%S/sub-store";
      SUB_STORE_FRONTEND_PATH = "${pkgs.sub-store-frontend}";
      SUB_STORE_FRONTEND_HOST = "::";
      SUB_STORE_FRONTEND_PORT = "3001";
      SUB_STORE_BACKEND_API_HOST = "::";
      SUB_STORE_BACKEND_API_PORT = "3000";
    };
    serviceConfig = {
      StateDirectory = "sub-store";
      StateDirectoryMode = "0700";
      ExecStart = "${lib.getExe pkgs.sub-store}";
      Restart = "on-failure";
      DynamicUser = true;
    };
    wantedBy = [ "multi-user.target" ];
  };
```
