From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Mon, 23 Mar 2026 23:14:10 +0000
Message-ID: <501959.c4114316239@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4114316239
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change, the integration test of zonewatch [fails](https://github.com/Luflosi/zonewatch/actions/runs/23453687157/job/68237201349):
```
Checking named configuration file...
zone example.org/IN: loading from master file /var/lib/bind/zones/example.org.zone failed: file not found
zone example.org/IN: not loaded due to errors.
_default/example.org/IN: file not found
```
If I set `services.bind.checkConfig = false;` it works again.

Here is the PR updating Nixpkgs to a version, which contains the commit from this PR: https://github.com/Luflosi/zonewatch/pull/101.

Here is the whole BIND related config (https://github.com/Luflosi/zonewatch/blob/15815ac8bd294a767a3413df1c21479c3fa46437/nix/tests/NixOS-integration-test.nix#L92-L102):
```nix
services.bind = {
  enable = true;
  forward = "only";
  forwarders = [];
  zones = {
    "example.org" = {
      file = "/var/lib/bind/zones/example.org.zone";
      master = true;
    };
  };
};
```
Am I getting an error because I'm setting `services.bind.zones."example.org".file = "/var/lib/bind/zones/example.org.zone"`, which `named-checkconf` can't read? Is this an unusual configuration? Or am I doing something else incorrectly?
