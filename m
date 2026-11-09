From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.14.0 -> 2.15.1
Date: Mon, 09 Nov 2026 16:21:33 +0000
Message-ID: <561222.c6745181379@nixpkgs.nixlore.dev>
In-Reply-To: <561222@nixpkgs.nixlore.dev>
References: <561222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561222#issuecomment-6745181379
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems GitHub updates `.merge_commit_sha` asynchronously. I monitored it, and now it is updated.
```console
> date; gh api repos/NixOS/nixpkgs/commits/$(gh api repos/NixOS/nixpkgs/pulls/561222 --jq '.merge_commit_sha') --jq '{
        merge_commit: .sha,
        created_at: .commit.committer.date,
        base_master_commit: .parents[0].sha,
        message: .commit.message
      }'
2026-11-09T20:19:37 JST
{
  "base_master_commit": "1de690d7bd75b80eab1805fb333e82732f038334",
  "created_at": "2026-11-09T01:12:05Z",
  "merge_commit": "8b1766e0a0394676019939dac14147fbd1745900",
  "message": "Merge 5248d323f0870e633df0e23754b976bfacde8d5a into 1de690d7bd75b80eab1805fb333e82732f038334"
}

> date; gh api repos/NixOS/nixpkgs/commits/$(gh api repos/NixOS/nixpkgs/pulls/561222 --jq '.merge_commit_sha') --jq '{
        merge_commit: .sha,
        created_at: .commit.committer.date,
        base_master_commit: .parents[0].sha,
        message: .commit.message
      }'
2026-11-10T00:57:38 JST
Get "https://api.github.com/repos/NixOS/nixpkgs/pulls/561222": dial tcp 20.27.177.116:443: connect: network is unreachable
{
gh: No commit found for SHA:  (HTTP 422)
  "message": "No commit found for SHA: ",
  "documentation_url": "https://docs.github.com/rest/commits/commits#get-a-commit",
  "status": "422"
}

> date; gh api repos/NixOS/nixpkgs/commits/$(gh api repos/NixOS/nixpkgs/pulls/561222 --jq '.merge_commit_sha') --jq '{
        merge_commit: .sha,
        created_at: .commit.committer.date,
        base_master_commit: .parents[0].sha,
        message: .commit.message
      }'
2026-11-10T00:58:15 JST
{
  "base_master_commit": "bb5cdabdffa829625e8cdaba9e39a813efddc4f4",
  "created_at": "2026-11-09T15:30:37Z",
  "merge_commit": "0a428ff9ac8d7f193c611df195b83a2b435a1603",
  "message": "Merge 5248d323f0870e633df0e23754b976bfacde8d5a into bb5cdabdffa829625e8cdaba9e39a813efddc4f4"
}
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561222`
Commit: `5248d323f0870e633df0e23754b976bfacde8d5a`

---
### `x86_64-linux`

  ✅ 1 package built:

- fishnet

---
### `aarch64-linux`

  ✅ 1 package built:

- fishnet

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/42650285641) (nixpkgs-review 4.0.0)
