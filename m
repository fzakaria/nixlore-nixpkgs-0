From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: utils.escapeSystemdExecArgs escapes systemd magic placeholders
Date: Tue, 15 Jul 2025 21:19:54 +0000
Message-ID: <425577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425577
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/424934 we tried to use `utils.escapeSystemdExecArgs` to escape systemd.exec calls of the systemd service to make sure arbitrary passed arguments get passed correctly.

The module implementation does pass some already well formed arguments that include magic systemd placeholders like in [here](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Specifiers).

When checking the implementation of `utils.escapeSystemdExecArgs` i am not really sure if the behavior observed is intended. See https://github.com/NixOS/nixpkgs/blob/c523da2ac5901323fd7b7f9950816b67309894ac/nixos/lib/utils.nix#L142 for ref.

When passing some argument like `"-remoteWrite.tmpDataPath=%C/vlagent/remote_write_tmp"` it gets escaped to `"-remoteWrite.tmpDataPath=%%C/vlagent/remote_write_tmp"` which breaks the logic of systemd resulting in a non functional fs path.

For the PR i now trying to use `utils.escapeSystemdExecArgs`  to just escape the arguments that can be passed arbitrary, tho i have the feeling that the implementation of  `utils.escapeSystemdExecArgs`  is a bit off, resulting me in creating the issue.

So is it intended that in such scenarios the maintainers just escape the arguments manually that do not include any placeholders?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425577
