From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: 1.3.2 -> 1.3.3
Date: Sun, 03 May 2026 03:34:12 +0000
Message-ID: <515941.r4215830631@nixpkgs.nixlore.dev>
In-Reply-To: <515941@nixpkgs.nixlore.dev>
References: <515941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515941#pullrequestreview-4215830631
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I looked into why Nix CI was removed in https://github.com/theopfr/somo/pull/156. According to the failed results, all errors were the same panic in linux.rs.

https://github.com/theopfr/somo/actions/runs/24414968360/job/71321577317
https://github.com/theopfr/somo/actions/runs/23122863139/job/71487060953
https://github.com/theopfr/somo/actions/runs/22866720018/job/66335434977
```
thread 'main' panicked at src/connections/linux.rs:87:25:
called `Result::unwrap()` on an `Err` value: NotFound(Some("/proc/3145"))
```
This was not a Nix-specific problem and has already been fixed in https://github.com/theopfr/somo/pull/160. So, updating to this version should be safe, and it may improve stability even on Nix.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515941`
Commit: `39d9bf0b9f2be090e262b6b7d91b08d85854bc27`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- somo

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- somo

Reviewed-by: kachick <kachick@users.noreply.github.com>
