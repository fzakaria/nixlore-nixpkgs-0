From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Mon, 21 Sep 2026 11:10:12 +0000
Message-ID: <504934.c5759527816@nixpkgs.nixlore.dev>
In-Reply-To: <504934@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#issuecomment-5759527816
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this in nixos-shell 

```
{
  pkgs,
  config,
  ...
}:
{

  environment.etc."nextcloud-admin-pass".text = "test123";
  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud35;
    hostName = "localhost";
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps) eurooffice;
    };
    extraAppsEnable = true;
    config.adminpassFile = "/etc/nextcloud-admin-pass";
    config.dbtype = "sqlite";
  };

  services.onlyoffice = {
    enable = true;
    package = pkgs.euro-office-documentserver;
    stateDir = "/var/lib/euro-office";
    hostname = "office.localhost";
    allowLocalConnections = true;
    securityNonceFile = "${pkgs.writeText "nixos-test-onlyoffice-nonce.conf" ''
      set $secure_link_secret "nixostest";
    ''}";
  };

}
```
i can configure the documentserver in nextcloud settings but loading a document stucks without any clear error message
