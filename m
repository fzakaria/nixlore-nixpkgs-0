From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Tue, 26 Aug 2025 20:25:31 +0000
Message-ID: <435930.rc2302062673@nixpkgs.nixlore.dev>
In-Reply-To: <435930.patch.49548431d7d7@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.patch.49548431d7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2302062673
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/tests.nix b/pkgs/build-support/fetchnextcloudapp/tests.nix

One missing line in `pkgs/test/default.nix`:

```
  fetchNextcloudApp = recurseIntoAttrs (callPackages ../build-support/fetchnextcloudapp/tests.nix { });
```

This wires up the tests so that they're able to be called. I did encounter a eval error when I added it though. Please test.
