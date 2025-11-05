From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Wed, 05 Nov 2025 14:42:15 +0000
Message-ID: <452665.c3491603300@nixpkgs.nixlore.dev>
In-Reply-To: <452665@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#issuecomment-3491603300
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. The commit conventions say each commit must be a separate logical unit, and the message must be formatted in a specific way.

In this case, we should have precisely two commits:

1. `maintainers: add greed`
2. `wifitui : init at 0.7.1` with optional additional "[Motivation for change. Link to release notes. Additional information.]" two lines below. Could include the one-line project description and github link, or just skip the additional stuff for now.

How do you do this from your current state in git? There's a bunch of ways, but the one that comes to mind to me:

1. Use `git reset HEAD~2` to convert the last two commits into staged
2. Use `git add --patch` to interactively add hunks of the commit, without adding the whole thing. Do the maintainer list part first. `git commit -m "maintainer: add greed"`
3. Then add the rest `git add .` and `git commit -m "wifitui: init at 0.7.1"`

If you wanted to add more details to the latter commit, you can instead do `git commit` and it will open your editor. Then you put in something like:

```
wifitui: init at 0.7.1

wifitui is a fast, featureful, friendly WiFi terminal UI for Linux.
https://github.com/shazow/wifitui/
```
