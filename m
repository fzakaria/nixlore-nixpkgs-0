From: "alixinne" <alixinne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: wrong type for mail_smtpstreamoptions
Date: Sat, 29 Nov 2025 15:34:11 +0000
Message-ID: <466290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466290
X-GitHub-Login: alixinne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

#460529 introduced options for nextcloud mailer configuration, but the `mail_smtpstreamoptions` option has the wrong type. While the [mailer option overview](https://docs.nextcloud.com/server/stable/admin_manual/configuration_server/config_sample_php_parameters.html#mail-smtpstreamoptions) describes the option has being an _array_, it should be understood as an _associative_ array as per PHP idioms, which means it's not a listOf string but rather an attrset of arbitrary values.

This can be seen in [another page in the official documentation](https://docs.nextcloud.com/server/stable/admin_manual/configuration_server/email_configuration.html#how-can-i-send-mail-using-self-signed-certificates-or-use-starttls-with-self-signed-certificates) which provides a valid value for this:
```php
"mail_smtpstreamoptions" => array(
    'ssl' => array(
        'allow_self_signed' => true,
        'verify_peer' => false,
        'verify_peer_name' => false
    )
),
```

### Steps to reproduce

Set mail_smtpstreamoptions to a value that matches the example documentation and build a system configuration that uses it:
```nix
{
  services.nextcloud.enable = true;
  services.nextcloud.settings.mail_smtpstreamoptions = {
    "ssl" = {
      "allow_self_signed" = true;
      "verify_peer" = false;
      "verify_peer_name" = false;
    };
  };
}
```

### Expected behaviour

Evaluation succeeds and configures nextcloud with the provided options

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/5na065064fk7h8kprh2vxihyivgq9n40-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/5na065064fk7h8kprh2vxihyivgq9n40-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `services.nextcloud.settings.mail_smtpstreamoptions' is not of type `list of string'. TypeError: Definition values:
       - In `/nix/store/fwx64w09smzivd7c6xvacsi6g324rzjz-7v95dlrvqybf9fcxb47zp8ai4bqzy1p8-source/modules/nixos/nextcloud/default.nix':
           {
             ssl = {
               allow_self_signed = true;
               verify_peer = false;
               verify_peer_name = false;
           ...

       note: trace involved the following derivations:
       derivation 'etc'
       derivation 'system-units'
       derivation 'unit-nextcloud-setup.service'
       derivation 'nextcloud-settings.json'
```

### Additional context

This was working in 25.05 since the mail_smtpstreamoptions was considered an extra option and not type-checked.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251122.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ankrh5hiy8hsgabqx49v4fc2bzpsxf89-lix-2.94.0/share`
 - nixpkgs: `/nix/store/ln8l0slgif9swi2716aawgv8xjlxqn90-source`




### Notify maintainers

@bachp @britter @dotlambda @Ma27 @provokateurin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466290
