From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-rss-feed: allow to override build features
Date: Tue, 11 Aug 2026 06:20:15 +0000
Message-ID: <551187.r4903446900@nixpkgs.nixlore.dev>
In-Reply-To: <551187@nixpkgs.nixlore.dev>
References: <551187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551187#pullrequestreview-4903446900
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not sure whether we do it this way in nixpkgs.

I think we rather use `with*`, so you would have boolean flags on the package:

```
withAtom ? false,
withJsonFeed ? false,
```

That you can overwrite in the `all-packages` and they then add the appropriate build features.

If some other reviewer thinks this is fine, I would suggest the code to use `inherit` though. 👍
