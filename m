From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: missing mimetype in code.desktop
Date: Wed, 05 Aug 2026 08:43:05 +0000
Message-ID: <549452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549452
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

If i right click in a folder under the option "Open Folder with" i should be able to select vscode.
vscode isn't presented as an option i need to use "Other aplication..." and search there for vscode.

### Steps to reproduce

Open dolphin -> any folder -> right click somewhere in the folder (not an file, the blank space) -> hover over option "Open folder with" -> see missing vscode.

### Expected behaviour

That vscode is an option to open the folder with.

### Screenshots

I want this:

https://github.com/user-attachments/assets/dbcedf32-7e6c-4131-96f3-16193727e4d8

### Relevant log output
```console

```
### Additional context

I created the screenshot with an code.desktop overlay where i added the following:
```
      MimeType=text/plain;inode/directory;application/x-code-workspace;
```
whole overlay in homemanager:
```
    xdg.dataFile."applications/code.desktop".enable = true;
    xdg.dataFile."applications/code.desktop".text = ''
      [Desktop Entry]
      Actions=new-empty-window
      Categories=Utility;TextEditor;Development;IDE
      MimeType=text/plain;inode/directory;application/x-code-workspace;
      Comment=Code Editing. Redefined.
      Exec=code %F
      GenericName=Text Editor
      Icon=vscode
      Keywords=vscode
      Name=Visual Studio Code
      StartupNotify=true
      StartupWMClass=Code
      Type=Application
      Version=1.5

      [Desktop Action new-empty-window]
      Exec=code --new-window %F
      Icon=vscode
      Name=New Empty Window

    '';
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.41, NixOS, 26.05 (Yarara), 26.05.20260801.6d65bfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/6w1nw8a92vz0h5wdaksryyn0p6jb4g90-source`

### Notify maintainers

@eadwu, @bobby285271, @johnrtitor, @JeffLabonte, @wetrustinprize, @oenu, @yuannan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549452
