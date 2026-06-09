From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/systemd.nix: `systemd.mounts`: Unit names not properly derived
Date: Tue, 09 Jun 2026 03:06:17 +0000
Message-ID: <515270.c4655643846@nixpkgs.nixlore.dev>
In-Reply-To: <515270@nixpkgs.nixlore.dev>
References: <515270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515270#issuecomment-4655643846
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note:

```
$ systemd-escape '/foo/./bar'
-foo-.-bar

[will@jace:~]
$ systemd-escape --path '/foo/./bar'
foo-bar

[will@jace:~]
$ systemd-escape --path '/foo/../bar'
Input '/foo/../bar' is not a normalized file system path, failed to escape.
```

We should ideally match what `systemd-escape` does *exactly*, including rejecting `..`, and preserving `.` if we were to add a non-path variant.
