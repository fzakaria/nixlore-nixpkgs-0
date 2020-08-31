From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate boot.cleanTmpDir?
Date: Mon, 31 Aug 2020 11:01:49 +0000
Message-ID: <96753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96753
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason: We now install `tmpfiles.d/tmp.conf` from `systemd` with the following content:
```
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

# See tmpfiles.d(5) for details

# Clear tmp directories separately, to make them easier to override
q /tmp 1777 root root 10d
q /var/tmp 1777 root root 30d
```

Which is pretty similar to our implementation:
```
systemd.tmpfiles.rules = optional config.boot.cleanTmpDir "D! /tmp 1777 root root";
```

From `man tmpfiles.d`:
> If multiple files specify the same path, the entry in the file with the lexicographically earliest name will be applied (note that lines suppressed due to the "!"  are filtered before application, meaning that if an early line carries the exclamation mark and is suppressed because of that, a later line matching in path will be applied). All other conflicting entries will be logged as errors.

So this shouldn't cause any errors in the log but the effect of `boot.cleanTmpDir = true;` is only that we also delete files that are newer than 10 days on each boot. Therefore I am not sure if we still need the option. It might be useful for some special cases though.

But in any case we should IMO mention in the description of `boot.cleanTmpDir = true;` that the files will now be deleted after 10 days anyway. Current description:
> Whether to delete all files in /tmp during boot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96753
