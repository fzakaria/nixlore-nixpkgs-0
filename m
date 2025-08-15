From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arashi: init at 25.08.3
Date: Fri, 15 Aug 2025 21:45:17 +0000
Message-ID: <433774.c3192835035@nixpkgs.nixlore.dev>
In-Reply-To: <433774@nixpkgs.nixlore.dev>
References: <433774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433774#issuecomment-3192835035
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still see the unrelated rebased commits.

The following _should_ autoremove them:

```sh
git fetch --all

git rebase upstream/HEAD

git push --force-with-lease
```

---

However, if they are still there the easiest way to get rid of them is an "interactive" rebase:

```
git rebase -i upstream/HEAD
```

This will open an editor (probably vi) and ask you what to do with the commits you're rebasing. You can simply delete the lines related to the unrelated commits, save and exit, and git will rebase without them.

---

If you can't figure out how to do an interactive rebase, then you can start fresh and cherry-pick the relevant commits:

```sh
git reset --hard upstream/HEAD

git cherry-pick be5b0cbe6ffd3e98366cd546a95ead2fbe102599

git cherry-pick 48488a16ca5ddf911642bddc76d5f2e4f117221a

git push --force-with-lease
```
