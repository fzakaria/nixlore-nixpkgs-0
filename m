From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Borg should be able to create the required path for the repository
Date: Tue, 27 Oct 2026 20:39:32 +0000
Message-ID: <579783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579783
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the `borgbackup` service, I've noticed that Borg will always fail if the repository path doesn't exist.

```nix
services = {
  borgbackup = {
    jobs = {
      home = {
        doInit = true;
        ...
        repo = "/mount/point/to/backup/path/${config.networking.hostName}"; # Path must be created manually beforehand :(
        ...
      };
    };
  };
};
```

I'm unsure if this was left like that by design, but it would be great if the service is able to create the path if it doesn't exist — as long as the package allows this.

Maintainer(s): @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579783
