From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Tue, 30 Jun 2026 09:12:42 +0000
Message-ID: <536719.r4598957424@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#pullrequestreview-4598957424
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks roughly ok, but your commit messages are off. You currently have:

```
de3da53305b2 nextcloud34: recognize@12.0.0
00d31a0f6249 nextcloud: nixpkgs-vet fixes
f04e3fef0a24 nextcloud34: 34.0.1
4ff99a0bbcdf nextcloudPackages: update
7a1f73700a18 nextcloud34: init at 34.0.0
```

This should be something like:

```
nextcloudPackages: update
nextcloud34: init at 34.0.1
nextcloud*: enable structuredAttrs, strictDeps
```

As you can derive from the above, I recommend squashing "init at 34.0.0" and "34.0.1", as well as the update commit with the recognize package commit. I do not care as much for the nixpkgs-vet fix commit message, but a committer (badum-tss) might not like the vagueness of it. Thanks!
