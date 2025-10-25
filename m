From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sillytavern: service tries to update the config and fails
Date: Sat, 25 Oct 2025 16:39:48 +0000
Message-ID: <455581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455581
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```
    services.sillytavern = {
      enable = true;
      port = 8045;
      whitelist = false;
      configFile =
        let
          config = ((pkgs.formats.yaml { }).generate "config.yaml" {
            api = {
              ollama = {
                enabled = true;
                api_url = "http://127.0.0.1:11434/v1";
                api_key = "";
                default_model = "huihui_ai/phi4-abliterated:14b";
                prompt_template = "alpaca";
                max_context_length = 32768;
                temperature = 0.7;
                top_p = 0.9;
                top_k = 40;
              };
            };
          });
        in
        "${config}";
    };
```

leads to:

```
Oct 25 17:28:13 pavel-am5 sillytavern[38957]: FATAL: Could not add missing config values to config.yaml Error: EROFS: read-only file system, open '/var/lib/SillyTavern/config.yaml'
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at Object.writeFileSync (node:fs:2425:20)
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at addMissingConfigValues (file:///nix/store/jdjn9ldw26j5la776rgi9ng69i1p3fyw-sillytavern-1.13.5/lib/node_modules/sillytavern/src/config-init>
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at initConfig (file:///nix/store/jdjn9ldw26j5la776rgi9ng69i1p3fyw-sillytavern-1.13.5/lib/node_modules/sillytavern/src/config-init.js:252:5)
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at CommandLineParser.parse (file:///nix/store/jdjn9ldw26j5la776rgi9ng69i1p3fyw-sillytavern-1.13.5/lib/node_modules/sillytavern/src/command-li>
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at file:///nix/store/jdjn9ldw26j5la776rgi9ng69i1p3fyw-sillytavern-1.13.5/lib/node_modules/sillytavern/server.js:8:41
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at ModuleJob.run (node:internal/modules/esm/module_job:345:25)
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:665:26)
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:     at async file:///nix/store/jdjn9ldw26j5la776rgi9ng69i1p3fyw-sillytavern-1.13.5/lib/node_modules/sillytavern/src/server-global.js:3:1 {
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:   errno: -30,
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:   code: 'EROFS',
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:   syscall: 'open',
Oct 25 17:28:13 pavel-am5 sillytavern[38957]:   path: '/var/lib/SillyTavern/config.yaml'
Oct 25 17:28:13 pavel-am5 sillytavern[38957]: }
```

I have to specify the full config, which is tedious. I think the proper way to handle that would be to copy the user-provided config file into a temporary file to which the ST user can write.

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.12, NixOS, 25.11 (Xantusia), 25.11.20251023.de79463`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/jbjpzwqzf0vq989s6y302jy1dff4z321-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455581
