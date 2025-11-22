From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-workstation: loss of focus is not recognised and keyboard input is still passed to the guest
Date: Sat, 22 Nov 2025 08:56:23 +0000
Message-ID: <463952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463952
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The vmware (workstation) application does not recognize that the mouse pointer is moved outside of the window and continues to process input from the keyboard. Thus the keyboard input intended for another application is passed to the running guest, which might be sensitive information not intended for the guest.

This could be an issue with wayland (plasma6).

### Steps to reproduce

Probably this happens only within Plasma6.

Start vmware.
Klick on the "File" tab -> context menu appears.
Move mouse out of the context menu and the vmware window ->  context menu is still displayed.
Click on (any) other item to be sure that the focus is no longer at vmware.
Press "cursor right" key on the keyboard -> context menu moves to the next tab in vmware.

To show that also the guest still receives keyboard input, start e.g. a MS-Windows (in my case it was a Win7 32-bit) as guest. Open e.g. the file explorer and go a few levels into the file tree. Move the mouse out of the vmware window. The bottom line of vmware should then changes from "To return to your computer, press Ctrl-Alt." to "To direct input to this VM, click inside or press Ctrl-G." (that is the intended behavior), but often (moderately quick mouse movement) this does not happen. If it does not happen, focus on any other application and press e.g. the backspace key. You see the guest's file explorer moving upwards in file tree.

### Expected behaviour

The vmware application should honor the loss of focus and stop processing the keyboard. Also the context menu (still displayed in forground) should close.

### Screenshots

_No response_

### Relevant log output

```console
$ vmware
[AppLoader] Cannot get library dependencies. (4a)
[AppLoader] Fallback to use all shipped libraries.
I/O warning : failed to load external entity "/etc/vmware/hostd/proxy.xml"
[AppLoader] Cannot get library dependencies. (4a)
[AppLoader] Fallback to use all shipped libraries.
/nix/store/3j2ykpv97m3jw2488xpad5g48wp8x7yd-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/3j2ykpv97m3jw2488xpad5g48wp8x7yd-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
```

### Additional context

I'm running Plasma6. I think the described behavior is connected with wayland.

VMware® Workstation 17 Pro 
17.6.4 build-24832109

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11pre897910.89c2b2330e73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nwkl6qniwivgslnp5mg4mj1m0aagpm25-nixos/nixos`

### Notify maintainers

  @cawilliamson
  @deinferno
  @vifino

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463952
