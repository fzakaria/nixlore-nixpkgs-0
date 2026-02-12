From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoview: init at 2.4.0
Date: Thu, 12 Feb 2026 18:43:47 +0000
Message-ID: <488876.c3892750057@nixpkgs.nixlore.dev>
In-Reply-To: <488876@nixpkgs.nixlore.dev>
References: <488876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488876#issuecomment-3892750057
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deployed the module successfully with this config:
```nix
{ pkgs, ... }:
{
  services.photoview = {
    enable = true;
    mediaPath = "/var/media/Pictures";
    database.passwordFile = pkgs.writeText "photoview-password" "example";
  };

  services.nginx.virtualHosts."photoview.uninsane.org" = {
    locations."/" = {
      proxyPass = "http://127.0.0.1:4001";
      recommendedProxySettings = true;
    };
  };
}
```
👍

https://github.com/user-attachments/assets/3e309e56-f40a-42ff-9fac-68ffd8c9f916
