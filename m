From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Tue, 03 Nov 2026 17:56:48 +0000
Message-ID: <580634.c6611511458@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#issuecomment-6611511458
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```python
    with subtest("chrome://newtab"):
        machine.send_key("ctrl-t")
        machine.wait_for_window("New Tab")
        machine.screenshot("newtab")
```

As I understand, the claim is that `newtab` looks the same as the initial page?

I can confirm this is what happens in Chromium code: they start with setting title, then render the page. (I will save the comment space to trace their code in detail but the gist is [this call](https://github.com/chromium/chromium/blob/2f9a11097447f226133bc1a31c787291a5eeab98/chrome/browser/ui/search/search_tab_helper.cc#L187) in `SearchTabHelper::DidStartNavigation`.)

@Ma27 was lucky elsewhere to hit some other X11 nspawn race that others (well... _me_) couldn't, perhaps there's some general slowness in their system that puts them on the "happy" path to catch these situations. :)

---

As I understand, the screenshots are only for debug purposes?.. You could probably `wait_for_text()` (for some text to be rendered in the tab, not the title - which is evidently too early to screenshot) if you want to stabilize their collection.
