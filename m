From: "Nicom50" <Nicom50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/web-servers/traefik.nix: 'group' option not applied correctly
Date: Mon, 15 Dec 2025 16:31:28 +0000
Message-ID: <471071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471071
X-GitHub-Login: Nicom50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The module option **group** appears not to be used correctly. As a beginner, I noticed the module hardcodes the "traefik" group in several places instead of using the configured cfg.group, so the configured group value is ignored.

# Proposed patch
I am a beginner — this change seemed logical to me but should be validated by maintainers.
```
@@ -119,7 +119,7 @@
   };
 
   config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 traefik traefik - -" ];
+    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 traefik '${cfg.group}' - -" ];
 
     systemd.services.traefik = {
       description = "Traefik web server";
@@ -157,12 +157,12 @@
     };
 
     users.users.traefik = {
-      group = "traefik";
+      group = cfg.group;
       home = cfg.dataDir;
       createHome = true;
       isSystemUser = true;
     };
 
-    users.groups.traefik = { };
+    users.groups.${cfg.group} = { };
   };
 }
```

### Steps to reproduce

I don't have the ability to run tests, but here are steps to verify:

Steps to reproduce:
1. Configure the traefik module with a custom group:
     - Set `services.traefik.group = "my-traefik"`
 2. Apply the configuration:
     - Run: `nixos-rebuild switch`
3. Verify traefik user group membership:
     - Run: `groups traefik`
        Expected: the traefik user is a member of "my-traefik"
4. Verify dataDir ownership/permissions (default /var/lib/traefik):
    - Run: `sudo ls -l /var/lib/traefik`
       Expected: directory exists and is owned by `traefik:my-traefik` with correct permissions (0700)


### Expected behaviour

Setting the module option services.traefik.group should make the module use that group everywhere (systemd tmpfiles, traefik user membership, group creation).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.1, NixOS, 25.11 (Xantusia), 25.11.20251215.c8cfcd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source`


### Notify maintainers

@jackrosenberg @infinisil 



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
GitHub: https://github.com/NixOS/nixpkgs/issues/471071
