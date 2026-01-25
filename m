From: "bjackman" <bjackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitmagnet: HTTP port option is wrong
Date: Sun, 25 Jan 2026 15:35:29 +0000
Message-ID: <483666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483666
X-GitHub-Login: bjackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The package defines an option called `services.bitmagnet.settings.http_server.port`. This didn't seem to take any effect when I applied it. 

I looked in the code and found that this option doesn't seem to exist, instead there is a [`local_address` option](https://github.com/bitmagnet-io/bitmagnet/blob/2b9e8eadd34c037830d1fa7470b5ef2746cd6388/internal/httpserver/config.go#L4).

When I set that option, it also didn't take any effect at first but a few minutes later (??? weird??) I started seeing the bitmagnet UI on the port I requested.

But...

```
brendan@pizza ~> bitmagnet config show | grep http
| http_server:                                | httpserver.Config         |                         |                         |         |
| http_server.gin_mode                        | string                    | 'release'               | 'release'               | default |
| http_server.local_address                   | string                    | ':3333'                 | ':3333'                 | default |
| http_server.options                         | []string                  | [*]                     | [*]                     | default |
| http_server.cors:                           | httpserver.CorsConfig     |                         |                         |         |
| http_server.cors.allow_credentials          | bool                      | false                   | false                   | default |
| http_server.cors.allow_private_network      | bool                      | false                   | false                   | default |
| http_server.cors.allowed_headers            | []string                  | [*]                     | [*]                     | default |
| http_server.cors.allowed_methods            | []string                  | []                      | []                      | default |
| http_server.cors.allowed_origins            | []string                  | [*]                     | [*]                     | default |
| http_server.cors.debug                      | bool                      | true                    | true                    | default |
| http_server.cors.exposed_headers            | []string                  | []                      | []                      | default |
| http_server.cors.max_age                    | int                       | 0                       | 0                       | default |
| http_server.cors.options_passthrough        | bool                      | false                   | false                   | default |
| http_server.cors.options_success_status     | int                       | 0                       | 0                       | default |
| tmdb.base_url                               | string                    | 'https://api.themovi... | 'https://api.themovi... | default |
```

While I do see the `local_address` option in the reported config, it doesn't actually match what I configured. I _guess_ this may be a separate bug in Bitmagnet itself?

### Steps to reproduce

```nix
  services.bitmagnet = {
    enable = true;
    openFirewall = true;
    settings.http_server = {
      port = ":9000";
    };
  };
```

SSH into the machine, `curl localhost:9000` doesn't work, `curl localhost:3333` gets you a connection.

Then set this:

```nix
  services.bitmagnet = {
    enable = true;
    openFirewall = true;
    settings.http_server = rec {
      port = ":${builtins.toString ports.bitmagnet.port}";
      local_address = port;
    };
  };
```

Also... wait for a while...? Then it starts wokring.

### Expected behaviour

Port configured by option

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260120.3ceaaa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/x2r24fmnvsmcb8sz2fqszbnp72v14hs2-source`

### Notify maintainers

@viraptor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483666
