From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why would someone disable `security.enableWrappers`?
Date: Mon, 11 May 2026 07:17:40 +0000
Message-ID: <518955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm configuring a NixOS image that I wish to deploy on an embedded target, and from some reason during the beginning of the process I had the following set1:
```nix
security.enableWrappers = false;
```
It took me a more then a full day to realize that due to this, many `pam` related `set{u,g}id` wrappers etc, are silently not configured at all, and that's why I can't login to this machine - not via tty, not as root, not into a vm image of the machine - no way at all.

During the debugging process I also had settings such as `users.users.<me>.password` and `users.users.<me>.openssh.authorizedKeys` etc, they are meaningless without PAM wrappers, and hence I was wondering, whether we should somehow ban or at least warn users from setting `security.enableWrappers = false`, because otherwise they will encounter nasty trouble.

Cccing relevant people according to `git blame`:

- @edef1c per 09325d24b685a3ab5507dc906ab4019696d33d59
- @rnhmjoj per 904f68fb0fc01cf4072c1215416eb4e2b9fc4e56
- @ixmatus  per #16654

1 Taken from some place in the internet, supposedly to avoid a few musl dependencies. However it turns out these musl dependencies are no issue at all, and I also can't allocate the source that suggested disabling the wrappers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518955
