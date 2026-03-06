From: "Okashichan" <Okashichan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gajim: switch to libspelling for spell checking
Date: Fri, 06 Mar 2026 13:19:02 +0000
Message-ID: <447737.c4011702322@nixpkgs.nixlore.dev>
In-Reply-To: <447737@nixpkgs.nixlore.dev>
References: <447737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447737#issuecomment-4011702322
X-GitHub-Login: Okashichan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well I guess you could strace what happens when you try to enable spell checking…

What? It works just about right for me. If that's an issue, you can always set `enableSpelling` to `false` by default. I can also see hunspell access with strace:
```
[pid 223080] access("/run/current-system/sw/share/hunspell/en_US.aff", F_OK) = 0
[pid 223080] access("/run/current-system/sw/share/hunspell/uk_UA.aff", F_OK) = 0
```

I haven't tested the PR really, but with the current 25.11 stable **(although it seems I should update, because my current version of Gajim is 2.3.6)**, it works just fine with those shenanigans:
```
(gajim.override {
  enableSpelling = true;
  gspell = pkgs.libspelling;
})
```
