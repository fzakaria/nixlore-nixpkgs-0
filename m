From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.datatypes: 1.2.6 -> 1.3.3
Date: Thu, 06 Aug 2026 18:59:50 +0000
Message-ID: <546626.c5208389608@nixpkgs.nixlore.dev>
In-Reply-To: <546626@nixpkgs.nixlore.dev>
References: <546626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546626#issuecomment-5208389608
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail in Nix because `$HOME` is `/homeless-shelter`.

For example,
```
***** test
 datetime.setDefaultFormats ('default', 'yyyy-MM-dd HH:mm:ss');
 datetime.setDefaultFormats ('defaultdate', 'yyyy/MM/dd');
 assert_equal (char (datetime (2024, 1, 1, 0, 0, 0)), '2024/01/01');
 assert_equal (datetime (2024, 1, 1, 0, 0, 0).Format, 'yyyy/MM/dd');
 m = datetime (2024, 1, [1, 2], [0, 12], 0, 0);
 assert_equal (m.Format, 'yyyy-MM-dd HH:mm:ss');
 datetime.setDefaultFormats ('reset');
!!!!! test failed
save: unable to open output file '/homeless-shelter/.octave_prefs.saving_in_progress'
shared variables
    savedDefaultFormat =
    savedDefaultDateFormat =
```
