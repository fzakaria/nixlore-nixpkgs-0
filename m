From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libreoffice-fresh: 25.8.2.2 -> 26.2.1.2, libreoffice-still: 25.2.6.2 -> 25.8.5.2, libreoffice-collabora: 25.04.1-1 -> 25.04.9-4
Date: Sat, 21 Mar 2026 22:53:54 +0000
Message-ID: <502046.rc2970461178@nixpkgs.nixlore.dev>
In-Reply-To: <502046.patch.5733caf502cf@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev> <502046.patch.5733caf502cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046#discussion_r2970461178
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
> @@ -103,6 +103,28 @@ index eb9abea5a538..a2d511607a48 100644
> [...]
> +index b1b6c9cc9d23..72990739711f 100644
> +--- i/sw/qa/extras/layout/layout5.cxx
> ++++ w/sw/qa/extras/layout/layout5.cxx
> +@@ -739,6 +739,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTdf106390)
> +
> + CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTableExtrusion1)
> + {
> ++    return; // fails due to missing font: DejaVu Sans

Any ideas what goes on here? We do pass `FONTCONFIG_FILE` that definitely contains DejaVu Sans… (style=Book instead of style=Regular?)
