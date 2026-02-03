From: "NeoTheFox" <NeoTheFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencloud: authentication keeps resetting citing tls: internal error
Date: Tue, 03 Feb 2026 09:49:51 +0000
Message-ID: <486515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486515
X-GitHub-Login: NeoTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

OpenCloud desktop keeps losing the authentication for desktop client and web UI, forcing a re-authentication ever few minutes. It can work briefly and then stops working again.

I've tried removing and re-creating the "proxy" directory, but that didn't help.

### Steps to reproduce

1) Use the .nix configuration provided to enable opencloud
2) Log-in with a desktop client
3) Get logged out randomly

### Expected behaviour

Clients stay authenticated

### Screenshots

_No response_

### Relevant log output

```console
Feb 03 13:22:59 server2 opencloud[6187]: {"level":"error","service":"ocdav","name":"eu.opencloud.web.ocdav","traceid":"b7c309f630698ef94201fde35a8d9a0c","request-id":"142d142e-e19c-4e29-b888-be3aa40639be","path":"/Photos/IMG_20260201_153512_409.jpg","spaceid":"8cc4d7e5-3a87-4e16-823e-40f180d3178e$da5405e0-56bd-4ee6-bed0-c26c3604df59","handler":"get","error":"Get \"https://redacted.host.name/data\": remote error: tls: internal error","time":"2026-02-03T13:22:59+04:00","message":"error performing http request"}
Feb 03 13:27:38 server2 opencloud[6187]: {"level":"error","service":"proxy","error":"failed to verify access token: token has invalid claims: token is expired","authenticator":"oidc","path":"/ocs/v2.php/apps/notifications/api/v1/notifications","user_agent":"Mozilla/5.0 (Linux) mirall/3.1.0 (OpenCloud, arch-6.18.8-3-cachyos ClientArchitecture: x86_64 OsArchitecture: x86_64)","client.address":"192.168.185.1","network.peer.address":"","network.peer.port":"","time":"2026-02-03T13:27:38+04:00","message":"failed to authenticate the request"}
Feb 03 13:27:38 server2 opencloud[6187]: {"level":"error","service":"proxy","error":"failed to get userinfo: Get \"https://redacted.host.name/konnect/v1/userinfo\": remote error: tls: internal error","authenticator":"oidc","path":"/graph/v1.0/me/drives","user_agent":"Mozilla/5.0 (Linux) mirall/3.1.0 (OpenCloud, arch-6.18.8-3-cachyos ClientArchitecture: x86_64 OsArchitecture: x86_64)","client.address":"192.168.185.1","network.peer.address":"","network.peer.port":"","time":"2026-02-03T13:27:38+04:00","message":"failed to authenticate the request"}
Feb 03 13:30:21 server2 opencloud[6187]: {"level":"error","service":"proxy","error":"failed to get userinfo: Get \"https://redacted.host.name/konnect/v1/userinfo\": remote error: tls: internal error","authenticator":"oidc","path":"/graph/v1.0/me/drives","user_agent":"Mozilla/5.0 (Linux) mirall/3.1.0 (OpenCloud, arch-6.18.8-3-cachyos ClientArchitecture: x86_64 OsArchitecture: x86_64)","client.address":"192.168.185.1","network.peer.address":"","network.peer.port":"","time":"2026-02-03T13:30:21+04:00","message":"failed to authenticate the request"}
Feb 03 13:30:55 server2 opencloud[6187]: {"level":"error","service":"proxy","error":"failed to get userinfo: Get \"https://redacted.host.name/konnect/v1/userinfo\": remote error: tls: internal error","authenticator":"oidc","path":"/graph/v1.0/me","user_agent":"Mozilla/5.0 (Linux) mirall/3.1.0 (OpenCloud, arch-6.18.8-3-cachyos ClientArchitecture: x86_64 OsArchitecture: x86_64)","client.address":"192.168.185.1","network.peer.address":"","network.peer.port":"","time":"2026-02-03T13:30:55+04:00","message":"failed to authenticate the request"}
Feb 03 13:31:21 server2 opencloud[6187]: {"level":"error","service":"proxy","error":"failed to get userinfo: Get \"https://redacted.host.name/konnect/v1/userinfo\": remote error: tls: internal error","authenticator":"oidc","path":"/graph/v1.0/me","user_agent":"Mozilla/5.0 (Linux) mirall/3.1.0 (OpenCloud, arch-6.18.8-3-cachyos ClientArchitecture: x86_64 OsArchitecture: x86_64)","client.address":"192.168.185.1","network.peer.address":"","network.peer.port":"","time":"2026-02-03T13:31:21+04:00","message":"failed to authenticate the request"}
Feb 03 13:31:27 server2 opencloud[6187]: {"level":"error","service":"proxy","error":"failed to get userinfo: Get \"https://redacted.host.name/konnect/v1/userinfo\": remote error: tls: internal error","authenticator":"oidc","path":"/ocs/v2.php/apps/notifications/api/v1/notifications/sse","user_agent":"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36","client.address":"192.168.185.1","network.peer.address":"","network.peer.port":"","time":"2026-02-03T13:31:27+04:00","message":"failed to authenticate the request"}
```

### Additional context

the config in question:

```
{ config, pkgs, ... }:
{
services.opencloud = {
  enable = true;
  address = "127.0.0.1";
  port = 9200;

  url = "https://redacted.host.name";

  stateDir = "/storage/opencloud/";

  settings = {
    token_manager.jwt_secret = "redacted";
  };

  environment = {
    OC_INSECURE="true";
    PROXY_TLS="false";
    INITIAL_ADMIN_PASSWORD="redacted";
  };

};

services.nginx.virtualHosts."redacted.host.name" = {

  forceSSL = true;
  useACMEHost = "host.name";

  locations = {
    "/" = {
      recommendedProxySettings = true;
      proxyPass = "http://127.0.0.1:9200";
    };
  };
};
}
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05pre938841.cb369ef2efd4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/a1r3zfr8lcb7wjv16pk0m29v791sci1a-nixos/nixos`

### Notify maintainers

@christoph-heiss 
@K900 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486515
