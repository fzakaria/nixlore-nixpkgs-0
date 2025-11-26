From: "Hyfudiar" <Hyfudiar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reaper: Nixpkgs ReaPack (and SWS, partly) not seen by REAPER without symlinking to store
Date: Wed, 26 Nov 2025 17:31:30 +0000
Message-ID: <465318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465318
X-GitHub-Login: Hyfudiar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Given a fresh installation of REAPER, ReaPack, and SWS extensions (through nixpkgs, in NixOS 25.05), the Extensions menu is nonexistent. This issue exists with both the stable and unstable versions. 

Installing the plugins manually/normally (putting the .so and script files into their appropriate locations in ~/.config/REAPER) will make the Extensions menu appear, but with only SWS (hence SWS not being my main concern here). 

The only way of getting ReaPack to appear at all is to create a symlink in ~/.config/REAPER/UserPlugins pointing to the plugin location in the nix store, but this gets overwritten as soon as you synchronize packages with ReaPack, which will overwrite the symlink with the updated plugin file.

### Steps to reproduce

- Add reaper, reaper-reapack-extension and reaper-sws-extension to environment.systemPackages.pkgs in configuration.nix and rebuild.
- Launch REAPER and check the toolbar for the Extensions menu (which has not appeared for me at this point)


To replicate manual installation, 

- download plugins from https://reapack.com/ and https://www.sws-extension.org/, 
- extract files and put plugins into ~/.config/REAPER/UserPlugins (and the scripts into ~/.config/REAPER/Scripts),  [NOTE - I think this directory should be made as soon as you launch REAPER for the first time, but it's possible that you may need to make it yourself)
- restart REAPER
- The Extensions menu should appear on the toolbar with a SWS submenu, but ReaPack doesn't appear as it should.


To replicate symlink partly working,

- with the other steps already done, delete the reaper_reapack-86_64.so file from ~/.config/REAPER/UserPlugins,
- create a symlink with that location/name pointing to the file with the same name in the nix store installed from reaper-reapack-extension,
- restart REAPER,
- a window will pop up about adding ReaPack repositories, just click OK
- the Extensions menu should now have a ReaPack entry,
- scroll over it and click "Synchronize Packages"
- it will check repos for updates and update outdated packages (which includes ReaPack)
- restart REAPER and ReaPack will be gone from the Extensions menu (or the Extensions menu will be gone entirely if you didn't install SWS extensions manually)

### Expected behaviour

ReaPack and SWS extensions should both appear under the Extensions menu on the toolbar

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I was originally going to add this as a reaper-reapack-extension issue, but given that it still has the issue of overwriting itself when symlinking it to the store directory, I feel like it might just be easier to install the plugins normally (into ~/.config/REAPER), but this just doesn't work for ReaPack for some reason, which seems like a REAPER issue. Additionally, this same issue exists for SWS installed from nixpkgs so it seems like it may be a more general problem.

(That being said, I'm quite new to NixOS, so maybe ReaPack overwriting itself in the store wouldn't be an issue and installing it that way is still preferable.)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.112-rt63, NixOS, 25.05 (Warbler), 25.05.20251124.1c8ba8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/79nihxkkd2gix5y4ijf0zmyznx04lghn-source`

### Notify maintainers

@atinba 
@ilian 
@orivej 
@uniquepointer 
@viraptor
 
Also adding the maintainer for reaper-reapack-extension because I don't really know what "side" the issue is on:

@pancaek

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465318
