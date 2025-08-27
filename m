From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 16:51:37 +0000
Message-ID: <435930.rc2304665786@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2304411318@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2304411318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304665786
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix

@philiptaron I tried now the changes (in last commit), and still I was receiving the same issue for `url` not having a value with your refactor same for `license`. Than I added:

```nix
# ...
  url ? null,
  license ? null,
```

Then I tried building the tests (I also tried many other fetchers but no luck at all:

```sh
nix-build -A fetchNextcloudApp.tests
error: attribute 'tests' in selection path 'fetchNextcloudApp.tests' not found
nix-build -A fetchDebianPatch.tests
error: the expression selected by the selection path 'fetchDebianPatch.tests' should be a set but is a function
nix-build -A fetchFromBitbucket.tests
error: the expression selected by the selection path 'fetchFromBitbucket.tests' should be a set but is a function
nix-build -A fetchgit.tests          
error: the expression selected by the selection path 'fetchgit.tests' should be a set but is a function
```
