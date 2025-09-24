From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Wed, 24 Sep 2025 22:03:27 +0000
Message-ID: <445168.c3330857227@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3330857227
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed tests are due to the function `realpath` from stdlib ~~being funny~~ being unable to stat `/var/lib/dpkg` on darwin.

Basically it is these lines of codes (`lib/dpkg/file.c:78`):

```c
char *
file_realpath(const char *pathname)
{
	char *resolved_path;

	resolved_path = realpath(pathname, NULL);
	if (resolved_path == NULL && errno != ENOENT) {
#ifdef PATH_MAX
		if (errno == EINVAL)
			return file_realpath_legacy(pathname);
#endif
		ohshite(_("cannot canonicalize pathname %s"), pathname);
	}

	return resolved_path;
}
```

Normally the when `resolved_path == NULL` is true, `errno != ENONET` is false (because the path `/var/lib/dpkg` does not exist) so that this function does not report an error. However, somehow in Nix builder on darwin, we actually have `errno == EPERM` instead of `ENOENT` (which is also strange because manpage of realpath(3) says it should have `EACCES` in this case instead of `EPERM`).

This is related to sandboxing on darwin. The tests succeed with sandbox = false but fail with sandbox = true and sandbox = relaxed.
