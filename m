From: "sehHeiden" <sehHeiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softmaker-{office,nx}: 2024.1234 -> 2026.1504
Date: Sun, 01 Nov 2026 21:34:09 +0000
Message-ID: <567623.c6564203861@nixpkgs.nixlore.dev>
In-Reply-To: <567623@nixpkgs.nixlore.dev>
References: <567623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567623#issuecomment-6564203861
X-GitHub-Login: sehHeiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — both points addressed.

- The PR template is back and filled in.
- Now built and tested on x86_64-linux (details in the body): hashes recomputed and matching, both packages build, `ldd` clean for all six binaries, and textmaker from both packages starts and shows a working window. It was opened untested before, sorry about that.
- Bumped to 1504 rather than 1502, which was already one service pack behind.

One question, because upstream's release timeline surprised me:

```
2026-04-11   Office 2024 revision 1234 uploaded   (what nixpkgs pins today)
2026-09-27   this PR opened                        (2026.1502)
2026-09-28   Office 2026 service pack 1504
2026-10-05   Office 2024 revision 1238 uploaded    (newer than 1504)
```

So the 2024 line received a fresh revision a week after the 2026 service pack, and nine days after this PR was opened. I moved the default to 2026 following the edition bump in 53953bbd and left `officeVersion` as the opt-in for 2024 users.

Is that the right call? Or should the 2024 line get its own attribute (`softmaker-office-2024`, pinned at 1238) so both editions stay installable without an override?
