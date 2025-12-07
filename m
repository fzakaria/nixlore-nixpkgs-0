From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roundcube: extra plugins aren't integrated properly
Date: Sun, 07 Dec 2025 16:03:37 +0000
Message-ID: <468713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468713
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I hope I'm not embarrassing myself by opening a bug report that's actually a config error. :-/ But I'm pretty confident that it's not a layer-8 problem.

I'm trying to use roundcube together with custom_from. However, roundcube complains that it can't find the plugin. Reason is that it's not accessing the correct plugins directory.

### Steps to reproduce

1. Configure roundcube to include the relevant package:

```
services.roundcube = {
  (...)
  package = pkgs.roundcube.withPlugins (plugins: [ plugins.custom_from ]);
  plugins = [
    (...)
    "custom_from"
  ];
};
```

2. I'm not using the configureNginx variable. Hence, I have to configure nginx manually:

```
services.nginx = {
  (...)
  virtualHosts."mail.example.com" = {
    # Resolves to /nix/store/cgcbhr81wl9qjvmzb292rhqwfkna28hi-roundcube-1.6.11-with-plugins/public_html
    root = "${config.services.roundcube.package}/public_html";
  };
};
```

With this, a custom package containing the custom_from plugin is created and nginx serves roundcube, without custom_from. In the log files it's complaining that it can't find the plugin:

> PHP Error: Failed to load plugin file /nix/store/n6njnjps2w13rhjb7ylpc24g83giprx8-roundcube-1.6.11/plugins/custom_from/custom_from.php in /nix/store/n6njnjps2w13rhjb7ylpc24g83giprx8-roundcube-1.6.11/program/lib/Roundcube/rcube_plugin_api.php on line 193 (POST /?_task=mail&_action=refresh)

As you can see, it's looking for the plugin in the non-customized package directory. Why, considering that we set nginx's root directory to the one with the customization?

From my understanding, it's because of the soft links used:

- The public_html directory in the custom-built roundcube is actually a softlink to the roundcube package without the custom plugin.
- Inside that non-customized public_html is a plugins directory, which is again a soft link to the plugins directory one level up.
- Therefore, roundcube will always only check the non-customized plugins directory.

### Expected behaviour

The problem can probably be solved by using a proper public_html instead of a soft link.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.1056.d9bc5c7dceb3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/parqzhqj7nq9kp04n8mfj7pqvfxzvixg-nixos-25.11/nixos`

### Notify maintainers

@nbdd0121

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468713
