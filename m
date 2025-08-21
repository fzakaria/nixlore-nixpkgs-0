From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 18:04:49 +0000
Message-ID: <435547.rc2291787263@nixpkgs.nixlore.dev>
In-Reply-To: <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2291787263
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,70 @@
> +name: Test
> +
> +on:
> +  pull_request:

Couldn't we define `paths` here so that this workflow only runs when CI files are modified?


E.g.:

```yaml
on:
  pull_request:
    .github/actions/**
    .github/workflows/*.yml
    ci/**
```

---

This would work in tandem with the `prepare` job below.
