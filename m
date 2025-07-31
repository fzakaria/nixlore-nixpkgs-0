From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Thu, 31 Jul 2025 14:30:20 +0000
Message-ID: <428377.rc2245572154@nixpkgs.nixlore.dev>
In-Reply-To: <428377.rc2231687274@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev> <428377.rc2231687274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#discussion_r2245572154
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -124,6 +143,95 @@ lib.makeOverridable (
> [...]
> +              {
> +                H: .sha,
> +                h: .sha[:7], # we always shorten hashes to the default of 7 characters for reproducibility
> +                T: .tree.sha,
> +                t: .tree.sha[:7],
> +                P: [.parents[] | .sha] | join(" "),
> +                p: [.parents[] | .sha[:7]] | join(" "),
> +                an: .author.name,

This is just parsed fields from Git object, I've made a repo to demonstrate this:
```
test-gh-api-names % git log --pretty=fuller
commit 0162f2a5fb2b7488c70238ed102cb228c5e36d7d (HEAD -> master)
Author:     The Other Random Author Name <with.another@random.email>
AuthorDate: Thu Jul 31 16:25:30 2025 +0200
Commit:     This Time With New Committer <yuriy.taraday@tweag.io>
CommitDate: Thu Jul 31 16:25:30 2025 +0200

    Thirs commit with more fun

commit e423467b28c396700563ad199d75f2028133991e (github/master)
Author:     The Other Random Author Name <with.another@random.email>
AuthorDate: Thu Jul 31 16:20:54 2025 +0200
Commit:     Yuriy Taraday <yuriy.taraday@tweag.io>
CommitDate: Thu Jul 31 16:20:54 2025 +0200

    Other name

commit 9293933fd6c9beae3a2eba68125ab73a2ec5af9c
Author:     The First Random Author Name <with.a@random.email>
AuthorDate: Thu Jul 31 16:20:35 2025 +0200
Commit:     Yuriy Taraday <yuriy.taraday@tweag.io>
CommitDate: Thu Jul 31 16:20:35 2025 +0200

    One name
```
Now from GitHub:
```shell
 test-gh-api-names % gh api /repos/YorikSar/test-gh-api-names/git/commits/9293933fd6c9beae3a2eba68125ab73a2ec5af9c -q '{author, committer}'
{
  "author": {
    "date": "2025-07-31T14:20:35Z",
    "email": "with.a@random.email",
    "name": "The First Random Author Name"
  },
  "committer": {
    "date": "2025-07-31T14:20:35Z",
    "email": "yuriy.taraday@tweag.io",
    "name": "Yuriy Taraday"
  }
}
 test-gh-api-names % gh api /repos/YorikSar/test-gh-api-names/git/commits/e423467b28c396700563ad199d75f2028133991e -q '{author, committer}'
{
  "author": {
    "date": "2025-07-31T14:20:54Z",
    "email": "with.another@random.email",
    "name": "The Other Random Author Name"
  },
  "committer": {
    "date": "2025-07-31T14:20:54Z",
    "email": "yuriy.taraday@tweag.io",
    "name": "Yuriy Taraday"
  }
}
 test-gh-api-names % gh api /repos/YorikSar/test-gh-api-names/git/commits/0162f2a5fb2b7488c70238ed102cb228c5e36d7d -q '{author, committer}'
{
  "author": {
    "date": "2025-07-31T14:25:30Z",
    "email": "with.another@random.email",
    "name": "The Other Random Author Name"
  },
  "committer": {
    "date": "2025-07-31T14:25:30Z",
    "email": "yuriy.taraday@tweag.io",
    "name": "This Time With New Committer"
  }
}
```
