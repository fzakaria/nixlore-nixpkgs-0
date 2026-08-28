From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: "Can't open Firefox because a copy of Firefox is already open" error when running on MacOS Golden Gate Developer Beta 2+
Date: Fri, 28 Aug 2026 00:17:21 +0000
Message-ID: <535123.c5446766187@nixpkgs.nixlore.dev>
In-Reply-To: <535123@nixpkgs.nixlore.dev>
References: <535123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535123#issuecomment-5446766187
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is two-fold:

1. For nixpkgs, we need to allow users to relocate datadir for wrapped firefox with an argument: https://github.com/NixOS/nixpkgs/pull/556611
2. Then users or their tooling need to set this argument.

(2) will depend on what a particular user uses as their config manager, if anything at all. For Home Manager, I have this: https://github.com/nix-community/home-manager/pull/9852 Other config managers may follow the example. The recommended path is: `Library/Application Support/org.nixos.firefox`.

Users will also need to migrate their existing datadir to the new location. Ideally, they do it before they migrate to MacOS 27, in which case they can do it from their terminal or file manager of choice without granting it Full disk access permissions. But if they already upgraded to macOS 27+, then they will have to grant their terminal this permission to execute the migration (feel free to revoke it afterwards).

The actual migration automation is not part of nixpkgs, nor it's part of Home Manager PR. But the gist of it is to copy `Library/Application Support/Firefox` to `Library/Application Support/org.nixos.firefox`. For my own migration, I use this:

```
# Do not carry extended attributes that may associate the copies with Mozilla's
# protected app-data directory. Preserve ordinary modes, timestamps, symlinks,
# and hard links, but create all destination files as the invoking user.
if ! cp \
  --recursive \
  --preserve=mode,timestamps,links \
  --no-preserve=ownership,xattr,context \
  "$source_dir/." \
  "$temporary_dir/"; then
  printf 'Failed to copy Firefox data; macOS may be denying access.\n' >&2
  exit 1
fi

# Never copy a live or stale profile lock.
find "$temporary_dir" -name .parentlock -delete
```

Make sure to close Firefox before running the migration.
