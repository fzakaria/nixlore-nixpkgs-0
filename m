From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Mon, 11 May 2026 15:00:25 +0000
Message-ID: <518061.c4421894494@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4421894494
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be related to my new tab override specifically. Not sure why it works fine on the non binary package however. my prefs work fine if i remove the new tab override. I guess this is an upstream problem with the binary build then.

If you want, try the below in your extraPrefs:

```js
ChromeUtils.importESModule("resource:///modules/AboutNewTab.sys.mjs").AboutNewTab.newTabURL = "https://example.com";
lockPref("general.smoothScroll", false);
```

you'll see that neither of these actually get applied. scrolling is still smooth, and new tab page is still default.
Using the non `-bin` package makes them both work. Removing the new tab override correctly disables smooth scrolling on the -bin package. The previous -bin package 150.0.1 also worked fine.
