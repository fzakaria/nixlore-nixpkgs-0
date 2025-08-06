From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module system: term "location" is ambiguous, change `loc` to `prefix` or `optionPath`
Date: Wed, 06 Aug 2025 12:17:19 +0000
Message-ID: <431445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431445
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the term `prefix` is used for prefixes of `loc`, where `loc` is an option path.
Normally, `loc` is a synonym for location, but `setDefaultModuleLocation` does not affect the `loc`, so this is a homonymous use of location, which is confusing.

Solution A:
Change all `loc` to `prefix`, and use the term location exclusively for `file`.
This is not wrong, as `loc` is a prefix of itself, and perhaps long option paths exist inside of it.

Solution B:
Rename all `loc` to `optionPath`. That's assuming all `loc`s are actually option paths, which seems sensible enough. Even if it's not technically an option path, it still has that shape, and I assume we don't have many of those that are user facing.

Solutions A + B = C:
Change it to `prefix` first, and change it to `optionPath` when we have option paths with integer keys for list indexes.

Solution D:
Rename `setDefaultModuleLocation` to `setDefaultModuleFile`. I don't like this, especially as we don't require `file` to be a real file and `deferredModule` values would violate that rule, as well as a few semi-anonymous modules that use `${__curPos.file}:${toString __curPos.line}`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431445
