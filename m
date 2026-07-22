From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] flameshot: toctou symlink attack fix (CVE-2026-62294)
Date: Wed, 22 Jul 2026 20:09:48 +0000
Message-ID: <544600.r4758348957@nixpkgs.nixlore.dev>
In-Reply-To: <544600@nixpkgs.nixlore.dev>
References: <544600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544600#pullrequestreview-4758348957
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am really confused about this "vulnerability". I think it might not have been properly patched upstream, or I didn't understand it at all.

I have tried the following:

```sh
ln -s $HOME/testingflameshot /tmp/2026-07-22_21-03.png # change to current date
```

where `$HOME/testingflameshot` does not exist

Then I ran
```sh
flameshot screen -n 0 --path /tmp
```

And watched the `$HOME/testingflameshot` file being created.

I tried unpatched 13.3.0, patched 13.3.0, and 14.0.0, all did this behaviour.

Anyway, this PR seems to patch it properly (as far as upstream is concerned), I just might not be grasping the vulnerability details.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
