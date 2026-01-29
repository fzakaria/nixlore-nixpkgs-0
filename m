From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add texinfoFull with Archive::Zip
Date: Thu, 29 Jan 2026 17:26:08 +0000
Message-ID: <485091.c3819155374@nixpkgs.nixlore.dev>
In-Reply-To: <485091@nixpkgs.nixlore.dev>
References: <485091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485091#issuecomment-3819155374
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test:

```
/tmp/texinfo-manual λ. curl -sO https://www.gnu.org/software/texinfo/manual/texinfo/texinfo.texi.tar.gz
/tmp/texinfo-manual λ. tar -xf texinfo.texi.tar.gz 
/tmp/texinfo-manual λ. ls -l
total 1972
-rw-r--r-- 1 identity users  23434 Feb 11  2024 fdl.texi
-rw-r--r-- 1 identity users   1365 Dec 19  2024 html_default_commands_args.texi
-rw-r--r-- 1 identity users  67685 Sep  3  2024 info-fr.texi
-rw-r--r-- 1 identity users  94487 Oct 10  2024 info-stnd.texi
-rw-r--r-- 1 identity users   6949 Dec 19  2024 pod2texi.texi
-rw-r--r-- 1 identity users   1048 Feb 11  2024 short-sample-ja.texi
-rw-r--r-- 1 identity users   1996 Feb 14  2024 short-sample-zh.texi
-rw-r--r-- 1 identity users     56 Nov  3  2024 test.texi
-rw-r--r-- 1 identity users 215104 Oct 21  2024 texi2any_api.texi
-rw-r--r-- 1 identity users     50 Feb 11  2024 texi2any_internals_indices.texi
-rw-r--r-- 1 identity users    492 Oct 10  2024 texi2any_internals_preamble.texi
-rw-r--r-- 1 identity users  13957 Dec 19  2024 texi2any_internals.texi
-rw-r--r-- 1 identity users 191475 Oct 10  2024 texi2oldapi.texi
-rw-r--r-- 1 identity users 868830 Dec 20  2024 texinfo.texi
-rw-r--r-- 1 identity users 423999 Jan 29 18:25 texinfo.texi.tar.gz
-rw-r--r-- 1 identity users  55015 Dec 20  2024 texinfo-tex-test.texi
-rw-r--r-- 1 identity users     95 Dec 17  2024 version-stnd.texi
-rw-r--r-- 1 identity users     97 Dec 21  2024 version.texi
-rw-r--r-- 1 identity users     95 Dec 17  2024 version-texi2any_api.texi
/tmp/texinfo-manual λ. texi2any --epub3 texinfo.texi
/tmp/texinfo-manual λ. ls -l
total 2400
-rw-r--r-- 1 identity users  23434 Feb 11  2024 fdl.texi
-rw-r--r-- 1 identity users   1365 Dec 19  2024 html_default_commands_args.texi
-rw-r--r-- 1 identity users  67685 Sep  3  2024 info-fr.texi
-rw-r--r-- 1 identity users  94487 Oct 10  2024 info-stnd.texi
-rw-r--r-- 1 identity users   6949 Dec 19  2024 pod2texi.texi
-rw-r--r-- 1 identity users   1048 Feb 11  2024 short-sample-ja.texi
-rw-r--r-- 1 identity users   1996 Feb 14  2024 short-sample-zh.texi
-rw-r--r-- 1 identity users     56 Nov  3  2024 test.texi
-rw-r--r-- 1 identity users 215104 Oct 21  2024 texi2any_api.texi
-rw-r--r-- 1 identity users     50 Feb 11  2024 texi2any_internals_indices.texi
-rw-r--r-- 1 identity users    492 Oct 10  2024 texi2any_internals_preamble.texi
-rw-r--r-- 1 identity users  13957 Dec 19  2024 texi2any_internals.texi
-rw-r--r-- 1 identity users 191475 Oct 10  2024 texi2oldapi.texi
-rw-r--r-- 1 identity users 434260 Jan 29 18:25 texinfo.epub
-rw-r--r-- 1 identity users 868830 Dec 20  2024 texinfo.texi
-rw-r--r-- 1 identity users 423999 Jan 29 18:25 texinfo.texi.tar.gz
-rw-r--r-- 1 identity users  55015 Dec 20  2024 texinfo-tex-test.texi
-rw-r--r-- 1 identity users     95 Dec 17  2024 version-stnd.texi
-rw-r--r-- 1 identity users     97 Dec 21  2024 version.texi
-rw-r--r-- 1 identity users     95 Dec 17  2024 version-texi2any_api.texi
```
