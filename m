From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 04:06:58 +0000
Message-ID: <452799.c3413774044@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3413774044
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this config:
```
systemd.services.komga = {
        serviceConfig = lib.mkForce {
          User = "komga";
          Group = "komga";
          Type = "simple";
          ExecStart = lib.getExe pkgs.komga;
          StateDirectory = "komga";
        };
}
```
and it works, so I'm thinking there's a systemd option there that it's preventing it from reading which DNS it should use from the host.
