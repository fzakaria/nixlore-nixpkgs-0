From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/open-webui: Swagger Docs doesn't work
Date: Sun, 21 Sep 2025 17:58:10 +0000
Message-ID: <445021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445021
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hello

As per the documentation, there should be a swagger UI at this address http://localhost:8080/docs

https://github.com/open-webui/docs/blob/203cb2afe135fcf07649da3d0eeff64b35262b6f/docs/getting-started/api-endpoints.md?plain=1#L22

The server finds the route, answers, but doesn't find assets (JavaScript and CSS files)

```sh
journalctl --follow --pager-end --unit open-webui.service
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.044 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /docs HTTP/1.1" 200
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.247 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /static/swagger-ui/swagger-ui.css HTTP/1.1" 404
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.255 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /static/swagger-ui/swagger-ui-bundle.js HTTP/1.1" 404
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.798 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /static/swagger-ui/favicon.png HTTP/1.1" 404
```

The service has a default configuration that serves the static files from the `/var/lib/open-webui/static` folder

```sh
systemctl cat open-webui.service | grep static
Environment="STATIC_DIR=/var/lib/open-webui/static"
```

When looking for these files in the folder, they are missing

```sh
sudo ls -l /var/lib/open-webui/static | grep swagger
```

But when i look in the Nix Store, i find the files

```sh
ls -l /nix/store/p5brdf6qg9wn34z4gl55bm0anr0izahi-open-webui-0.6.28/lib/python3.13/site-packages/open_webui/static/swagger-ui/
total 2372
-r--r--r-- 7 root root    5043 1970-01-01 01:00 favicon.png
-r--r--r-- 7 root root 2239137 1970-01-01 01:00 swagger-ui-bundle.js
-r--r--r-- 7 root root  179354 1970-01-01 01:00 swagger-ui.css
```

I use stable NixOS but i use Open WebUI's package from unstable
https://gitlab.com/pinage404/dotfiles/-/blob/db27af6be5ee676d187b3b741ae5d17e5441d3dc/systems/service/ollama.nix#L26

How to make Open WebUI's Swagger UI work ?


### Steps to reproduce

1. Enable Open WebUI (i use [this config](https://gitlab.com/pinage404/dotfiles/-/blob/db27af6be5ee676d187b3b741ae5d17e5441d3dc/systems/service/ollama.nix#L26))
   ```nix
   {
     services.open-webui.enable = true;
     services.open-webui.package = pkgs.unstable_unfree.open-webui;
     services.open-webui.environment = {
       ANONYMIZED_TELEMETRY = "False";
       DO_NOT_TRACK = "True";
       SCARF_NO_ANALYTICS = "True";
       WEBUI_URL = "http://localhost:8080";
   
       STATIC_DIR = "${config.services.open-webui.stateDir}/static";
       DATA_DIR = "${config.services.open-webui.stateDir}/data";
       HF_HOME = "${config.services.open-webui.stateDir}/hf_home";
       SENTENCE_TRANSFORMERS_HOME = "${config.services.open-webui.stateDir}/transformers_home";
     };
   }
   ```
1. Go to http://localhost:8080/docs
1. Observe the white page with the error in the web browser's console and Open WebUI's log (`journalctl --follow --pager-end --unit open-webui.service`)

### Expected behaviour

I would like to see the Swagger UI

### Screenshots

_No response_

### Relevant log output

```console
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.044 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /docs HTTP/1.1" 200
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.247 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /static/swagger-ui/swagger-ui.css HTTP/1.1" 404
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.255 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /static/swagger-ui/swagger-ui-bundle.js HTTP/1.1" 404
sept. 21 19:43:51 framework-16 open-webui[309611]: 2025-09-21 19:43:51.798 | INFO     | uvicorn.protocols.http.h11_impl:send:473 - 127.0.0.1:38830 - "GET /static/swagger-ui/favicon.png HTTP/1.1" 404
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.05 (Warbler), 25.05.20250918.d2ed996`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/hic2fp3zlixhc3xkdxy65ispjs6biz69-source`

### Notify maintainers

@shivaraj-bh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445021
