From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add official icon
Date: Fri, 23 Jan 2026 18:34:17 +0000
Message-ID: <482912.c3791710442@nixpkgs.nixlore.dev>
In-Reply-To: <482912@nixpkgs.nixlore.dev>
References: <482912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482912#issuecomment-3791710442
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation:

1. I don't think that Play URL is going to expire.
2. `pkgs/build_support` is where the fetchers for nixpkgs live.  I think it would be feasible to write this derivation:

```
fetchAppIcon {
  id = "com.playstack.balatro.android";
  storefront = "google"; (or "apple" or "fdroid")
  hash = "…"
}
```

For Apple, you fetch `https://itunes.apple.com/search?term=$id&entity=software`, `lists.findFirst` for `dict.bundleId == $id`, and then pull `dict.artworkUrl512`.  For Google and FDroid, you use the aforementioned `app-icon` library.  (For Google, you might have to additionally lob off the `=` at the end that tells the server what size to compress the image to.)

But I'm not sure I'm keen to spend the weekend writing it.
