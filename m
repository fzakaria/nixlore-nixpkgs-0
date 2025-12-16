From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Tue, 16 Dec 2025 14:41:52 +0000
Message-ID: <470407.c3660900997@nixpkgs.nixlore.dev>
In-Reply-To: <470407@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#issuecomment-3660900997
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Proton Pass CLI fails to access the Linux kernel keyring because the default session keyring is created with restrictive group permissions that prevent the user from writing to it.

The default session keyring `_uid_ses.1000` is created with group ID `65534` (nogroup), which the user doesn't belong to:

```sh
 > keyctl show
Session Keyring
 844533279 --alswrv   1000 65534  keyring: _uid_ses.1000
 764978731 --alswrv   1000 65534   \_ keyring: _uid.1000
 805469897 --alswrv   1000   100   \_ user: keyring-rs:cli-local-key@ProtonPassCLI
```

When `pass-cli login` attempts to store its encryption key, the `add_key()` syscall fails with `EACCES` because the user cannot write to a keyring owned by group 65534:

```sh
> strace -e keyctl result/bin/pass-cli login
keyctl(KEYCTL_GET_KEYRING_ID, KEY_SPEC_SESSION_KEYRING, 0) = 521763819
keyctl(KEYCTL_GET_PERSISTENT, -1, KEY_SPEC_SESSION_KEYRING) = 8888588
keyctl(KEYCTL_SEARCH, 521763819, "user", "keyring-rs:cli-local-key@ProtonP"..., 0) = -1 EACCES (Permission denied)
```

Creating a temporary session with `keyctl session -` works because it creates a new keyring with the user's primary group (100):

```sh
> keyctl session -
> keyctl show
Session Keyring
 119596364 --alswrv   1000   100  keyring: _ses
 
> result/bin/pass-cli login  # Now works successfully
> keyctl show
Session Keyring
 119596364 --alswrv   1000   100  keyring: _ses
 904111115 --alswrv   1000   100   \_ user: keyring-rs:cli-local-key@ProtonPassCLI
```

However, this keyring is ephemeral and destroyed when the shell exits, forcing a re-login each time.

Has anyone successfully packaged applications using the Linux kernel keyring on NixOS? I couldn't find examples in nixpkgs that handle this scenario.
