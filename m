From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: notifications don't work due to missing binaries
Date: Mon, 03 Nov 2025 19:33:02 +0000
Message-ID: <458213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458213
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Crowdsec module notifications don't work due to missing binaries.

### Steps to reproduce

Use any notification. For example, I used a Discord notification like this:

```nix
services.crowdsec.localConfig.notifications = [
  {
    type = "http";
    name = "http_discord";
    format = ''
      {
        "content": "```\n{{range . -}}{{$alert := . -}}{{range .Decisions -}}- {{.Value}} will get **{{.Type}}** for the next '{{.Duration}}' for triggering '{{.Scenario}}'\n{{end -}}{{end -}}\n```"
      }
    '';
    group_threshold = 5;
    log_level = "info";
    method = "POST";
    headers = { Content-Type = "application/json"; };
    url = "your-webhook-url-here";
  }
];
```

And then use it on any profile:

```nix
services.crowdsec.localConfig.profiles = [
  {
    decisions = [
      {
        duration = "4h";
        type = "ban";
      }
    ];
    filters = [
      "Alert.Remediation == true && Alert.GetScope() == 'Ip'"
    ];
    notifications = [
      "http_discord" # or whatever you named yours
    ];
    name = "default_ip_remediation";
    on_success = "break";
  }
# ...
];
```

Then rebuild your system, Crowdsec will crash on startup.

### Expected behaviour

Expected the built-in notification plugins to work.

### Screenshots

_No response_

### Relevant log output

```console
[...]

time="2025-11-03T20:17:03+01:00" level=fatal msg="api server init: plugin broker: loading plugin: binary for plugin http_discord not found"
crowdsec.service: Control process exited, code=exited, status=1/FAILURE
```

### Additional context

It seems the Crowdsec package does not specify the notification binaries as `subPackages` either, so they don't get compiled. I don't know if I should also open an issue for that, but I'm opening this instead because the description for [localConfig.notifications](https://search.nixos.org/options?channel=unstable&show=services.crowdsec.localConfig.notifications&query=services.crowdsec.localConfig.) implies this should work already.

I have also tried placing the latest Crowdsec release `notification-http` binary in the plugins folder but it failed with this:
```
[...]
level=error msg="plugin process exited" error="signal: bad system call (core dumped)" id=2627643 plugin=/etc/crowdsec/plugins/notification-http
level=fatal msg="api server init: plugin broker: loading plugin: Unrecognized remote plugin message: Failed to read any lines from plugin's stdout. This usually means the plugin was not compiled for this architecture, the plugin is missing dynamic-link libraries necessary to run, the plugin is not executable by this process due to file permissions, or the plugin failed to negotiate the initial go-plugin protocol handshake. Additional notes about plugin:  Path: /etc/crowdsec/plugins/notification-http Mode: -rwxr-x--- Owner: 956 [crowdsec] (current: 956 [crowdsec])  Group: 951 [crowdsec] (current: 951 [crowdsec])  ELF architecture: EM_X86_64 (current architecture: amd64)"
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6-zen1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-pre20251101-dev_85db5e3
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /etc/nix/substituter-switcher.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/iqkllfqcfilmaylmwnkbngmvpdwsilcp-lix-2.94.0-pre20251101-dev_85db5e3/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`


### Notify maintainers

@M0ustach3
@TornaxO7
@06kellyjac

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458213
