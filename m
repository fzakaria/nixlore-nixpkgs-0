From: "becomer00t" <becomer00t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitlab: container registry externalPort cannot be unset, leading to registry urls containing :443
Date: Sat, 08 Nov 2025 15:10:33 +0000
Message-ID: <459779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459779
X-GitHub-Login: becomer00t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have a GitLab server running using NixOS, with Caddy performing reverse proxy duty in front of it.

I have enabled the Container Registry and assigned it a domain. For the purpose of this example, let's say `registry.gitlab.mydomain.com`. My Caddy instance is setup to terminate TLS fo this domain and forward it to the registry internal port (8001) in my case.

Given Caddy is serving TLS on the default port (443), and the fact that `externalPort` is required by the NixOS module, I have tried setting it to 443. The problem here now is that GItLab includes this in all pull URLs, for example, one of my containers pull URLs is

`registry.gitlab.mydomain.com:443/mygroup/myrepo/myimage:1.0.0`

Which is unnecessary since docker automatically uses port 443.

If I patch the module and allow for `externalPort` to be null, then this problem goes away and the gitlab.yml appears as follows:
```
        externalPort = mkOption {
          type = lib.types.nullOr types.port;
          description = "External port used to access registry from the internet. This should be left as null if you are serving over TLS using the default port (443).";
          default = null;
        };
```
```
    "registry": {
      "api_url": "http://127.0.0.1:8001/",
      "enabled": true,
      "host": "registry.gitlab.mydomain.com",
      "issuer": "gitlab-issuer",
      "key": "/var/gitlab/registry/registry.key",
      "port": null
    },
```
Which resolves the problem in the Web UI and in the CI variables.

### Steps to reproduce

1. Enable the GitLab module. I used the config below
```
    gitlab = {
      enable = true;

      databasePasswordFile = <omitted>;
      initialRootPasswordFile = <omitted>;

      host = "web.gitlab.mydomain.com";
      port = 443;
      https = true;

      secrets = {
        <omitted>
      };

      registry = {
        enable = true;
        host = "127.0.0.1";
        port = 8001;
        certFile = "/var/gitlab/registry/registry.crt";
        keyFile = "/var/gitlab/registry/registry.key";
        externalAddress = "registry.gitlab.mydomain.com";
        externalPort = 443
      };

      extraConfig = {
        gitlab = {
          time_zone = "Etc/UTC";

          default_can_create_group = false;
          impersonation_enabled = false;
          initial_gitlab_product_usage_data = false;
        };

        prometheus = {
          enabled = true;
          address = "127.0.0.1:9090";
        };
      };
    };
```
2. Setup Caddy or similar reverse proxy to route to GitLab. In my case this is a simple reverse proxy directive pointing at the GItLab registry port
```
        @registry host registry.gitlab.mydomain.com
        handle @registry {
          reverse_proxy 127.0.0.1:8001
        }
```
3. Visit the GitLab UI, create a project, head to the Container Registry, and then observe the URLs for pushing / pulling. It will have `registry.gitlab.mydomain.com:443` rather than `registry.gitlab.mydomain.com`.

4. Attempt to fix by removing the `externalPort` option from the NixOS configuration. This does not work since `The option `services.gitlab.registry.externalPort' was accessed but has no value defined. Try setting the option.`

### Expected behaviour

The port number (443) is not displayed in my GitLab UI or CI variables. I should not have to set externalPort since it is the default port that Docker will use to pull the image, or the module observes it is the default port and omits it from GitLab's config so that it doesn't show in the UI / CI variables.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251103.7241bcb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/n3y1agsxk00472a1f0jwyp9jmzpy7xl8-source`

### Notify maintainers

@globin @krav @leona-ya @talyz @yayayayaka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459779
