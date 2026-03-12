From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/monica: "Permission denied" when updating app URL
Date: Thu, 12 Mar 2026 10:20:54 +0000
Message-ID: <499205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499205
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I tried to set up Monica with a minimal configuration, so I didn't specify [`appURL`](https://search.nixos.org/options?channel=unstable&query=services.monica.appURL&show=services.monica.appURL) in the initial configuration. After realising I wanted to serve from a subdirectory, I fixed the configuration, but the suggested command to update the app URL doesn't work:

```console
In StreamHandler.php line 219:
                                                                                                                                                            
  There is no existing directory at "/nix/store/6591k4czc10av6sgrlh2vwzfxylifcmd-monica-4.1.2/storage/logs" and it could not be created: Permission denied
[nix-shell:/nix/store/6591k4czc10av6sgrlh2vwzfxylifcmd-monica-4.1.2]$ echo $?
1
```

### Steps to reproduce

1. Create a minimal Monica configuration like this:
   ```
   config.services.monica = {
     appKeyFile = config.sops.secrets.monicaAppKey.path;
     enable = true;
    };
   ```
1. Deploy
2. Add `appURL = "https://${config.services.monica.hostname}/monica";` to the configuration
3. Deploy
4. `cd /nix/store/*-monica-4.1.2`
5. `nix-shell --packages php`
6. `php artisan monica:update-url https://$(hostname --fqdn) https://$(hostname --fqdn)/monica`

I also tried to run this command from `/var/lib/monica`, with different results:

```console
$ nix-shell --packages php --run 'sudo --user=monica sh -c "cd /var/lib/monica && php /nix/store/*-monica-4.1.2/artisan monica:update-url https://$(hostname --fqdn) https://$(hostname --fqdn)/monica"'
   ERROR  Command "monica:update-url" is not defined. Did you mean one of these?  

  ⇂ monica:admin  
  ⇂ monica:calculatestatistics  
  ⇂ monica:clean  
  ⇂ monica:davclients  
  ⇂ monica:getversion  
  ⇂ monica:moveavatars  
  ⇂ monica:moveavatarstophotosdirectory  
  ⇂ monica:newaddressbooksubscription  
  ⇂ monica:passport  
  ⇂ monica:ping  
  ⇂ monica:test-email  
  ⇂ monica:update  
  ⇂ monica:updategravatars  
```

The documentation for the most likely candidates (`monica:admin` and `monica:update`) was not relevant. Running `monica:update` on a hunch did not help.

### Expected behaviour

The URL update should succeed

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

Since I have not added any data to the service, instructions to delete the relevant files and start over would also be useful. I tried to do this myself:

1. Removed `services.monica`
2. Deployed
3. Removed everything found by `fd --case-sensitive --exclude=/nix monica /`, that is, `/run/monica/` and `/var/lib/monica/`
4. Rebooted
5. Re-instated `services.monica`
6. Deployed

But the last step failed. From `journalctl --unit=monica-setup`:

```text
   INFO  Seeding database.
-----------------------------
|
| Welcome to Monica v4.1.2
|
-----------------------------
In Connection.php line 760:
                                                                               
  [Illuminate\Database\QueryException (42S02)]
  SQLSTATE[42S02]: Base table or view not found: 1146 Table 'monica.accounts'
   doesn't exist (SQL: select count(*) as aggregate from `accounts`)
```

After repeating the steps above and _also_ deleting `/var/lib/mysql/` I got the service to start, but it still serves Monica on the root of the host 😢. It looks like the [nginx configuration](https://github.com/NixOS/nixpkgs/blob/62dc67aa6a52b4364dd75994ec00b51fbf474e50/nixos/modules/services/web-apps/monica.nix#L373C13-L373C20) doesn't take `appURL` into account.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`

### Notify maintainers

@piotrkwiecinski @sehqlr @Guekka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499205
