From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow customising generated autoconfig.js
Date: Tue, 10 Feb 2026 21:26:07 +0000
Message-ID: <488743.c3880797561@nixpkgs.nixlore.dev>
In-Reply-To: <488743@nixpkgs.nixlore.dev>
References: <488743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488743#issuecomment-3880797561
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we do this with a structured API instead of stringified?

I _guess_, but the existing `extraPrefs` is just a string despite being approximately the same thing. Also, `autoconfig.js`/`mozilla.cfg` are both [fully-fledged JS files](https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig), so it can make sense to use things besides `pref("some.key", "value")` – I don't think it's beneficial to restrict users to just setting prefs, when we already have `extraPolicies` which can be used to apply prefs in a structured way.
