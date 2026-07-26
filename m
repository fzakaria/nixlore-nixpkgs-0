From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacsPackages.org
Date: Sun, 26 Jul 2026 13:53:19 +0000
Message-ID: <545949.c5083772979@nixpkgs.nixlore.dev>
In-Reply-To: <545949@nixpkgs.nixlore.dev>
References: <545949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545949#issuecomment-5083772979
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I happen to have the tarball with the old hash on my system.

Apparently, upstream changes metadata of the tarball.  We need to either update the hash or bump to the new version.

```console
$ nix run nixpkgs#diffoscopeMinimal -- org-old.tar org-new.tar
--- org-old.tar
+++ org-new.tar
├── file list
│ @@ -1,179 +1,179 @@
│ -drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-08 17:36:28.000000 org-9.8.7/
│ +drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-04 21:08:14.000000 org-9.8.7/
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1921 2023-12-22 22:03:28.000000 org-9.8.7/README.org
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    99911 2026-07-08 17:36:22.000000 org-9.8.7/orgguide.info
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    99911 2026-07-04 21:08:12.000000 org-9.8.7/orgguide.info
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1151 2025-11-30 22:09:29.000000 org-9.8.7/CONTRIBUTE.org
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     2160 2026-07-08 17:36:27.000000 org-9.8.7/README-elpa
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     3976 2026-07-08 17:34:32.000000 org-9.8.7/Makefile
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     2642 2026-07-08 17:34:34.000000 org-9.8.7/local.mk
│ -drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-08 17:34:32.000000 org-9.8.7/etc/
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     2160 2026-07-04 21:08:14.000000 org-9.8.7/README-elpa
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     3976 2026-07-04 21:06:29.000000 org-9.8.7/Makefile
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     2642 2026-07-04 21:06:31.000000 org-9.8.7/local.mk
│ +drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-04 21:06:29.000000 org-9.8.7/etc/
│  drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-02-06 22:03:51.000000 org-9.8.7/etc/styles/
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    20966 2020-12-15 23:52:38.000000 org-9.8.7/etc/styles/OrgOdtContentTemplate.xml
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1349 2026-01-02 10:03:56.000000 org-9.8.7/etc/styles/README
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    70392 2026-02-06 22:03:51.000000 org-9.8.7/etc/styles/OrgOdtStyles.xml
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)      737 2021-07-09 09:02:34.000000 org-9.8.7/etc/Makefile
│  drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2021-10-02 21:02:35.000000 org-9.8.7/etc/csl/
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    22195 2021-10-02 21:02:35.000000 org-9.8.7/etc/csl/chicago-author-date.csl
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)      320 2021-10-02 21:02:35.000000 org-9.8.7/etc/csl/README
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    11368 2021-10-02 21:02:35.000000 org-9.8.7/etc/csl/locales-en-US.xml
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   366821 2026-07-08 17:34:32.000000 org-9.8.7/etc/ORG-NEWS
│ -drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-08 17:34:36.000000 org-9.8.7/
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   157463 2026-07-08 17:34:36.000000 org-9.8.7/org-loaddefs.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     2470 2026-07-08 17:34:32.000000 org-9.8.7/ol-doi.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     4336 2026-07-08 17:34:32.000000 org-9.8.7/ob-awk.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   366821 2026-07-04 21:06:29.000000 org-9.8.7/etc/ORG-NEWS
│ +drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-04 21:06:33.000000 org-9.8.7/
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   157463 2026-07-04 21:06:33.000000 org-9.8.7/org-loaddefs.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     2470 2026-07-04 21:06:29.000000 org-9.8.7/ol-doi.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     4336 2026-07-04 21:06:29.000000 org-9.8.7/ob-awk.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     6167 2026-01-02 10:03:56.000000 org-9.8.7/ol-eww.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     2548 2026-01-02 10:03:56.000000 org-9.8.7/ob-sass.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    20720 2026-01-02 10:03:56.000000 org-9.8.7/ob-R.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     2956 2026-07-08 17:34:32.000000 org-9.8.7/ob-org.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     2956 2026-07-04 21:06:29.000000 org-9.8.7/ob-org.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    29186 2026-01-25 22:03:56.000000 org-9.8.7/org-faces.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     7647 2026-01-02 10:03:56.000000 org-9.8.7/ob-lua.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    72813 2026-07-08 17:34:32.000000 org-9.8.7/org-lint.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    31228 2026-07-08 17:34:32.000000 org-9.8.7/org-protocol.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    18692 2026-07-08 17:34:32.000000 org-9.8.7/org-timer.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    74983 2026-07-08 17:34:32.000000 org-9.8.7/org-colview.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    72813 2026-07-04 21:06:29.000000 org-9.8.7/org-lint.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    31228 2026-07-04 21:06:29.000000 org-9.8.7/org-protocol.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    18692 2026-07-04 21:06:29.000000 org-9.8.7/org-timer.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    74983 2026-07-04 21:06:29.000000 org-9.8.7/org-colview.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    37661 2026-02-07 22:05:41.000000 org-9.8.7/oc-csl.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    29887 2026-07-08 17:34:32.000000 org-9.8.7/ox-md.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     7023 2026-07-08 17:34:32.000000 org-9.8.7/ob-lob.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    13113 2026-07-08 17:34:32.000000 org-9.8.7/org-inlinetask.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    29887 2026-07-04 21:06:29.000000 org-9.8.7/ox-md.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     7023 2026-07-04 21:06:29.000000 org-9.8.7/ob-lob.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    13113 2026-07-04 21:06:29.000000 org-9.8.7/org-inlinetask.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     4299 2026-01-02 10:03:57.000000 org-9.8.7/ol-rmail.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    52262 2026-07-08 17:34:32.000000 org-9.8.7/ox-publish.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   247306 2026-07-08 17:34:32.000000 org-9.8.7/org-table.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   122047 2026-07-08 17:34:32.000000 org-9.8.7/ol.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   304128 2026-07-08 17:34:32.000000 org-9.8.7/ox.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    81335 2026-07-08 17:34:32.000000 org-9.8.7/ox-texinfo.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    52262 2026-07-04 21:06:29.000000 org-9.8.7/ox-publish.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   247306 2026-07-04 21:06:29.000000 org-9.8.7/org-table.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   122047 2026-07-04 21:06:29.000000 org-9.8.7/ol.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   304128 2026-07-04 21:06:29.000000 org-9.8.7/ox.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    81335 2026-07-04 21:06:29.000000 org-9.8.7/ox-texinfo.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     2566 2026-01-02 10:03:56.000000 org-9.8.7/ol-eshell.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1519 2026-01-02 10:03:56.000000 org-9.8.7/ob-css.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    26643 2026-07-08 17:34:32.000000 org-9.8.7/org-feed.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    20776 2026-07-08 17:34:32.000000 org-9.8.7/ob-java.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    26643 2026-07-04 21:06:29.000000 org-9.8.7/org-feed.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    20776 2026-07-04 21:06:29.000000 org-9.8.7/ob-java.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    18365 2026-01-02 10:03:56.000000 org-9.8.7/oc-biblatex.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    30250 2026-07-08 17:34:32.000000 org-9.8.7/org-entities.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   140730 2026-07-08 17:34:32.000000 org-9.8.7/org-list.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    30250 2026-07-04 21:06:29.000000 org-9.8.7/org-entities.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   140730 2026-07-04 21:06:29.000000 org-9.8.7/org-list.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     4944 2026-01-02 10:03:56.000000 org-9.8.7/ol-man.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    79827 2026-07-08 17:34:32.000000 org-9.8.7/org-compat.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     2433 2026-07-08 17:34:32.000000 org-9.8.7/Makefile
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    79827 2026-07-04 21:06:29.000000 org-9.8.7/org-compat.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     2433 2026-07-04 21:06:29.000000 org-9.8.7/Makefile
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    12206 2026-04-01 21:04:25.000000 org-9.8.7/ob-csharp.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    72542 2026-07-08 17:34:32.000000 org-9.8.7/org-macs.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    39254 2026-07-08 17:34:32.000000 org-9.8.7/org-footnote.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    38250 2026-07-08 17:34:32.000000 org-9.8.7/org-fold.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    72542 2026-07-04 21:06:29.000000 org-9.8.7/org-macs.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    39254 2026-07-04 21:06:29.000000 org-9.8.7/org-footnote.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    38250 2026-07-04 21:06:29.000000 org-9.8.7/org-fold.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     6625 2026-01-02 10:03:57.000000 org-9.8.7/org-tempo.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    44591 2026-07-08 17:34:32.000000 org-9.8.7/org-keys.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    44591 2026-07-04 21:06:29.000000 org-9.8.7/org-keys.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     4040 2026-01-02 10:03:56.000000 org-9.8.7/ob-eshell.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    31305 2026-07-08 17:34:32.000000 org-9.8.7/org-refile.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    34322 2026-07-08 17:34:32.000000 org-9.8.7/ol-bibtex.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    34985 2026-07-08 17:34:32.000000 org-9.8.7/org-cycle.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    20071 2026-07-08 17:34:32.000000 org-9.8.7/ob-comint.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    43055 2026-07-08 17:34:32.000000 org-9.8.7/org-mobile.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    31305 2026-07-04 21:06:29.000000 org-9.8.7/org-refile.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    34322 2026-07-04 21:06:29.000000 org-9.8.7/ol-bibtex.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    34985 2026-07-04 21:06:29.000000 org-9.8.7/org-cycle.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    20071 2026-07-04 21:06:29.000000 org-9.8.7/ob-comint.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    43055 2026-07-04 21:06:29.000000 org-9.8.7/org-mobile.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    10152 2026-01-02 10:03:56.000000 org-9.8.7/ob-octave.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    17096 2026-07-08 17:34:32.000000 org-9.8.7/org-indent.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   131402 2026-07-08 17:34:32.000000 org-9.8.7/org-clock.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   894493 2026-07-08 17:34:32.000000 org-9.8.7/org.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    17096 2026-07-04 21:06:29.000000 org-9.8.7/org-indent.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   131402 2026-07-04 21:06:29.000000 org-9.8.7/org-clock.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   894493 2026-07-04 21:06:29.000000 org-9.8.7/org.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     5569 2026-01-02 10:03:56.000000 org-9.8.7/ob-screen.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    16895 2026-07-08 17:34:32.000000 org-9.8.7/ob-lilypond.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    16895 2026-07-04 21:06:29.000000 org-9.8.7/ob-lilypond.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    16240 2026-01-02 10:03:56.000000 org-9.8.7/ob-haskell.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    10202 2026-07-08 17:34:32.000000 org-9.8.7/org-goto.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    61918 2026-07-08 17:34:32.000000 org-9.8.7/org-src.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    63862 2026-07-08 17:34:32.000000 org-9.8.7/org-persist.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    10202 2026-07-04 21:06:29.000000 org-9.8.7/org-goto.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    61918 2026-07-04 21:06:29.000000 org-9.8.7/org-src.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    63862 2026-07-04 21:06:29.000000 org-9.8.7/org-persist.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1538 2026-01-02 10:03:56.000000 org-9.8.7/ob-makefile.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   169783 2026-07-08 17:34:32.000000 org-9.8.7/ox-odt.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   169783 2026-07-04 21:06:29.000000 org-9.8.7/ox-odt.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    15758 2026-01-02 10:03:57.000000 org-9.8.7/org-duration.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    47677 2026-01-02 10:03:57.000000 org-9.8.7/org-element-ast.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    36089 2026-07-08 17:34:32.000000 org-9.8.7/org-attach.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     3752 2026-07-08 17:34:32.000000 org-9.8.7/ol-docview.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    36089 2026-07-04 21:06:29.000000 org-9.8.7/org-attach.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     3752 2026-07-04 21:06:29.000000 org-9.8.7/ol-docview.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     6712 2026-02-14 22:19:08.000000 org-9.8.7/ob-eval.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    40179 2026-07-08 17:34:32.000000 org-9.8.7/ox-man.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     9642 2026-07-08 17:34:32.000000 org-9.8.7/ob-ref.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    40563 2026-07-08 17:34:32.000000 org-9.8.7/ox-koma-letter.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    47171 2026-07-08 17:34:32.000000 org-9.8.7/ox-beamer.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     7057 2026-07-08 17:34:32.000000 org-9.8.7/ob-processing.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    40179 2026-07-04 21:06:29.000000 org-9.8.7/ox-man.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     9642 2026-07-04 21:06:29.000000 org-9.8.7/ob-ref.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    40563 2026-07-04 21:06:29.000000 org-9.8.7/ox-koma-letter.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    47171 2026-07-04 21:06:29.000000 org-9.8.7/ox-beamer.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     7057 2026-07-04 21:06:29.000000 org-9.8.7/ob-processing.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    18484 2026-01-02 10:03:56.000000 org-9.8.7/ob-shell.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    25660 2026-07-08 17:34:32.000000 org-9.8.7/org-archive.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    20839 2026-07-08 17:34:32.000000 org-9.8.7/ol-bbdb.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   159597 2026-07-08 17:34:32.000000 org-9.8.7/ox-html.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     4510 2026-07-08 17:34:32.000000 org-9.8.7/ob-emacs-lisp.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    25660 2026-07-04 21:06:29.000000 org-9.8.7/org-archive.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    20839 2026-07-04 21:06:29.000000 org-9.8.7/ol-bbdb.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   159597 2026-07-04 21:06:29.000000 org-9.8.7/ox-html.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     4510 2026-07-04 21:06:29.000000 org-9.8.7/ob-emacs-lisp.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     5612 2026-01-02 10:03:56.000000 org-9.8.7/ob-calc.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     3312 2026-01-02 10:03:56.000000 org-9.8.7/ob-dot.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    16339 2026-07-08 17:34:32.000000 org-9.8.7/org-datetree.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    16339 2026-07-04 21:06:29.000000 org-9.8.7/org-datetree.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    10602 2026-01-04 22:03:52.000000 org-9.8.7/ob-ruby.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    80993 2026-07-08 17:34:32.000000 org-9.8.7/ox-ascii.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    80993 2026-07-04 21:06:29.000000 org-9.8.7/ox-ascii.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     4244 2026-01-02 10:03:56.000000 org-9.8.7/ob-groovy.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     9365 2026-07-08 17:34:32.000000 org-9.8.7/ol-w3m.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     9365 2026-07-04 21:06:29.000000 org-9.8.7/ol-w3m.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    12589 2026-01-02 10:03:56.000000 org-9.8.7/ob-gnuplot.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     7890 2026-01-02 10:03:56.000000 org-9.8.7/ob-js.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    42452 2026-07-08 17:34:32.000000 org-9.8.7/oc-basic.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    90722 2026-07-08 17:34:32.000000 org-9.8.7/org-capture.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    42452 2026-07-04 21:06:29.000000 org-9.8.7/oc-basic.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    90722 2026-07-04 21:06:29.000000 org-9.8.7/org-capture.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    17638 2026-01-02 10:03:56.000000 org-9.8.7/ob-C.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    17698 2026-07-08 17:34:32.000000 org-9.8.7/org-habit.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    74798 2026-07-08 17:34:32.000000 org-9.8.7/oc.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    17698 2026-07-04 21:06:29.000000 org-9.8.7/org-habit.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    74798 2026-07-04 21:06:29.000000 org-9.8.7/oc.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    13003 2026-01-02 10:03:56.000000 org-9.8.7/ob-julia.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    23127 2026-01-02 10:03:56.000000 org-9.8.7/ob-python.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     5705 2026-01-02 10:03:57.000000 org-9.8.7/org-attach-git.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1320 2026-01-02 10:03:56.000000 org-9.8.7/ob.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    35623 2026-07-08 17:34:32.000000 org-9.8.7/org-id.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   149232 2026-07-08 17:34:32.000000 org-9.8.7/ob-core.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     6951 2026-07-08 17:34:32.000000 org-9.8.7/ob-fortran.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    35623 2026-07-04 21:06:29.000000 org-9.8.7/org-id.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   149232 2026-07-04 21:06:29.000000 org-9.8.7/ob-core.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     6951 2026-07-04 21:06:29.000000 org-9.8.7/ob-fortran.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    12697 2026-04-01 21:04:25.000000 org-9.8.7/ob-latex.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    83945 2026-04-02 09:04:34.000000 org-9.8.7/org-fold-core.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    19146 2026-01-02 10:03:57.000000 org-9.8.7/org-num.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    16821 2026-07-08 17:34:32.000000 org-9.8.7/ob-sql.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    16821 2026-07-04 21:06:29.000000 org-9.8.7/ob-sql.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    17988 2026-01-02 10:03:57.000000 org-9.8.7/org-macro.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     7771 2026-01-02 10:03:56.000000 org-9.8.7/ol-info.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)      618 2026-07-08 17:34:35.000000 org-9.8.7/org-version.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)      618 2026-07-04 21:06:32.000000 org-9.8.7/org-version.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     5357 2026-01-02 10:03:56.000000 org-9.8.7/ob-perl.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    39512 2026-07-08 17:34:32.000000 org-9.8.7/org-mouse.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    39512 2026-07-04 21:06:29.000000 org-9.8.7/org-mouse.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1409 2026-01-02 10:03:56.000000 org-9.8.7/ob-matlab.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     3657 2026-01-02 10:03:56.000000 org-9.8.7/ob-sed.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    13005 2026-07-08 17:34:32.000000 org-9.8.7/ob-scheme.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   370842 2026-07-08 17:34:32.000000 org-9.8.7/org-element.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   452976 2026-07-08 17:34:32.000000 org-9.8.7/org-agenda.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    13005 2026-07-04 21:06:29.000000 org-9.8.7/ob-scheme.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   370842 2026-07-04 21:06:29.000000 org-9.8.7/org-element.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   452976 2026-07-04 21:06:29.000000 org-9.8.7/org-agenda.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     3783 2026-04-01 21:04:25.000000 org-9.8.7/oc-bibtex.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    49078 2026-07-08 17:34:32.000000 org-9.8.7/ox-icalendar.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     6456 2026-07-08 17:34:32.000000 org-9.8.7/ob-plantuml.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    49078 2026-07-04 21:06:29.000000 org-9.8.7/ox-icalendar.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     6456 2026-07-04 21:06:29.000000 org-9.8.7/ob-plantuml.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     9826 2026-01-02 10:03:56.000000 org-9.8.7/ol-irc.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     3203 2026-01-02 10:03:56.000000 org-9.8.7/ob-forth.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     8254 2026-01-02 10:03:56.000000 org-9.8.7/ob-maxima.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    18705 2026-07-08 17:34:32.000000 org-9.8.7/ob-exp.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    18705 2026-07-04 21:06:29.000000 org-9.8.7/ob-exp.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     8277 2026-01-02 10:03:56.000000 org-9.8.7/oc-natbib.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    13955 2026-01-02 10:03:56.000000 org-9.8.7/ob-clojure.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     5398 2026-01-02 10:03:56.000000 org-9.8.7/ob-table.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     7987 2026-01-02 10:03:57.000000 org-9.8.7/ol-mhe.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    12888 2026-07-08 17:34:32.000000 org-9.8.7/org-crypt.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    12888 2026-07-04 21:06:29.000000 org-9.8.7/org-crypt.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     6307 2026-01-02 10:03:56.000000 org-9.8.7/ob-ocaml.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    30828 2026-07-08 17:34:32.000000 org-9.8.7/ob-tangle.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     5406 2026-07-08 17:34:32.000000 org-9.8.7/ob-sqlite.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    13867 2026-07-08 17:34:32.000000 org-9.8.7/ox-org.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    30828 2026-07-04 21:06:29.000000 org-9.8.7/ob-tangle.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     5406 2026-07-04 21:06:29.000000 org-9.8.7/ob-sqlite.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    13867 2026-07-04 21:06:29.000000 org-9.8.7/ox-org.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     8547 2026-05-09 09:04:47.000000 org-9.8.7/ob-ditaa.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    20906 2026-01-02 10:03:57.000000 org-9.8.7/org-ctags.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    17010 2026-02-07 22:05:41.000000 org-9.8.7/org-pcomplete.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    11428 2026-01-02 10:03:56.000000 org-9.8.7/ol-gnus.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   187066 2026-07-08 17:34:32.000000 org-9.8.7/ox-latex.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   187066 2026-07-04 21:06:29.000000 org-9.8.7/ox-latex.el
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     5370 2026-04-01 21:04:25.000000 org-9.8.7/ob-lisp.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    28542 2026-07-08 17:34:32.000000 org-9.8.7/org-plot.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)      701 2026-07-08 17:36:24.000000 org-9.8.7/dir
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     4038 2026-07-08 17:36:28.000000 org-9.8.7/news
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    28542 2026-07-04 21:06:29.000000 org-9.8.7/org-plot.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)      701 2026-07-04 21:08:12.000000 org-9.8.7/dir
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     4038 2026-07-04 21:08:14.000000 org-9.8.7/news
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    35149 2026-01-13 22:03:30.000000 org-9.8.7/COPYING
│ -drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-08 17:36:22.000000 org-9.8.7/doc/
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   856669 2026-07-08 17:34:32.000000 org-9.8.7/doc/org-manual.org
│ +drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-07-04 21:08:12.000000 org-9.8.7/doc/
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   856669 2026-07-04 21:06:29.000000 org-9.8.7/doc/org-manual.org
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     2421 2026-01-02 10:03:56.000000 org-9.8.7/doc/doc-setup.org
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)    97829 2026-07-08 17:36:21.000000 org-9.8.7/doc/orgguide.texi
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)     3541 2026-07-08 17:34:32.000000 org-9.8.7/doc/Makefile
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    97829 2026-07-04 21:08:11.000000 org-9.8.7/doc/orgguide.texi
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)     3541 2026-07-04 21:06:29.000000 org-9.8.7/doc/Makefile
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    24372 2021-05-20 09:02:47.000000 org-9.8.7/doc/fdl.org
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)       95 2026-07-08 17:36:04.000000 org-9.8.7/doc/org-version.inc
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)       95 2026-07-04 21:07:56.000000 org-9.8.7/doc/org-version.inc
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1851 2020-12-15 23:52:38.000000 org-9.8.7/doc/.aspell.org.conf
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     1326 2021-05-20 09:02:48.000000 org-9.8.7/doc/pdflayout.sty
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)    24123 2026-01-02 10:03:56.000000 org-9.8.7/doc/orgcard.tex
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)      675 2020-12-15 23:52:38.000000 org-9.8.7/doc/dir
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)       10 2020-12-15 23:52:38.000000 org-9.8.7/doc/.nosearch
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)   325847 2021-05-20 09:02:48.000000 org-9.8.7/doc/texinfo.tex
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     7642 2022-10-04 09:03:10.000000 org-9.8.7/doc/Documentation_Standards.org
│ --rw-r--r--   0 elpa      (1002) elpa      (1003)    88000 2026-07-06 09:07:36.000000 org-9.8.7/doc/org-guide.org
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)   964444 2026-07-08 17:36:03.000000 org-9.8.7/doc/org.texi
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)    88000 2026-06-14 21:05:49.000000 org-9.8.7/doc/org-guide.org
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)   964444 2026-07-04 21:07:56.000000 org-9.8.7/doc/org.texi
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)      142 2021-05-20 09:02:47.000000 org-9.8.7/doc/htmlxref.cnf
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)      456 2026-07-08 17:36:25.000000 org-9.8.7/org-pkg.el
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)  1178361 2026-07-08 17:36:09.000000 org-9.8.7/org.info
│ --rw-rw-r--   0 elpa      (1002) elpa      (1003)      557 2026-07-08 17:34:32.000000 org-9.8.7/.dir-locals.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)      456 2026-07-04 21:08:12.000000 org-9.8.7/org-pkg.el
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)  1178361 2026-07-04 21:08:01.000000 org-9.8.7/org.info
│ +-rw-r--r--   0 elpa      (1002) elpa      (1003)      557 2026-07-04 21:06:29.000000 org-9.8.7/.dir-locals.el
│  drwxr-xr-x   0 elpa      (1002) elpa      (1003)        0 2026-01-02 10:03:56.000000 org-9.8.7/git-hooks/
│  -rwxr-xr-x   0 elpa      (1002) elpa      (1003)     1457 2026-01-02 10:03:56.000000 org-9.8.7/git-hooks/prepare-commit-msg
│  -rwxr-xr-x   0 elpa      (1002) elpa      (1003)     5289 2026-01-02 10:03:56.000000 org-9.8.7/git-hooks/commit-msg
│  -rw-r--r--   0 elpa      (1002) elpa      (1003)     4042 2026-01-02 10:03:56.000000 org-9.8.7/git-hooks/commit-msg-files.awk
│  -rwxr-xr-x   0 elpa      (1002) elpa      (1003)     1701 2026-01-02 10:03:56.000000 org-9.8.7/git-hooks/post-commit
│  -rwxr-xr-x   0 elpa      (1002) elpa      (1003)     2830 2026-01-02 10:03:56.000000 org-9.8.7/git-hooks/pre-commit
│  -rwxr-xr-x   0 elpa      (1002) elpa      (1003)     2959 2026-01-02 10:03:56.000000 org-9.8.7/git-hooks/pre-push
├── org-9.8.7/doc/org-version.inc
│ @@ -1,3 +1,3 @@
│  @c automatically generated, do not edit
│  @set VERSION 9.8.7 (9.8.7-cdc168)
│ -@set DATE 2026-07-08
│ +@set DATE 2026-07-04
```
