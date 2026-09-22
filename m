From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: weblate
Date: Tue, 22 Sep 2026 16:59:31 +0000
Message-ID: <565921.c5780586725@nixpkgs.nixlore.dev>
In-Reply-To: <565921@nixpkgs.nixlore.dev>
References: <565921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565921#issuecomment-5780586725
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surface analysis:

- weblate/fonts/models.py have the FONT_STORAGE that presumably have its root (from data_dir("fonts")) set to /build/source/data-test/xdist-kxczyp2_/fonts
- weblate/utils/data.py define data_dir, joining settings.DATA_DIR and the path ("fonts")
- weblate/settings_test.py seems to define the DATA_DIR for the path as DATA_DIR = os.path.join(BASE_DIR, "data-test")

Conclusion: where does this xdist-kxczyp2_ come from?
