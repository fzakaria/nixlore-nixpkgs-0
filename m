From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-pass-cli: Unable to login to new install
Date: Tue, 12 May 2026 17:24:20 +0000
Message-ID: <519229.c4433054587@nixpkgs.nixlore.dev>
In-Reply-To: <519229@nixpkgs.nixlore.dev>
References: <519229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519229#issuecomment-4433054587
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, `pass-cli` attempts to access the Linux keyring system, which you likely haven’t configured (you’ll need to make sure a session keyring is created). However, what you probably want is for `pass-cli` to access your d-bus keyring (e.g., `gnome-keyring`). To achieve this, set the following environment variable:

```
export PROTON_PASS_LINUX_KEYRING=dbus
```

After making this change, you should be able to log in.

See https://protonpass.github.io/pass-cli/get-started/configuration/#1-keyring-storage-default.
