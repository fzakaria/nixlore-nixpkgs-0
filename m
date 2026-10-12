From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/tenstorrent: init
Date: Mon, 12 Oct 2026 21:21:37 +0000
Message-ID: <569761.c6132834890@nixpkgs.nixlore.dev>
In-Reply-To: <569761@nixpkgs.nixlore.dev>
References: <569761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569761#issuecomment-6132834890
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot (did not know actually) to put `nixpkgs-maintainers` as parent of the `tenstorrent` team (on https://github.com/orgs/NixOS/teams/tenstorrent/edit) to get it approved by a NixOS org owner. So the team was not included in today's sync of `maintainers/github-teams.json`. Thanks @liberodark for spotting this.

```console
$ gh api orgs/NixOS/teams --paginate --jq '.[] | select(.slug == "radicle") | {slug, parent: .parent.slug}'
{
  "parent": "nixpkgs-maintainers",
  "slug": "radicle"
}

$ gh api orgs/NixOS/teams --paginate --jq '.[] | select(.slug == "tenstorrent") | {slug, parent: .parent.slug}'
{
  "parent": null,
  "slug": "tenstorrent"
}
```
