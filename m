From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace: set license
Date: Sun, 17 May 2026 02:11:10 +0000
Message-ID: <516986.c4468863503@nixpkgs.nixlore.dev>
In-Reply-To: <516986@nixpkgs.nixlore.dev>
References: <516986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516986#issuecomment-4468863503
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked harder for a license, and I found some notes about redistribution in the source archive, here's the findings:

```console
$ set -x; curl -fSsLO $(nix eval --raw 'nixpkgs#replace.src.url'); set +x
+ nix eval --raw 'nixpkgs#replace.src.url'
+ curl -fSsLO http://hpux.connect.org.uk/ftp/hpux/Users/replace-2.24/replace-2.24-src-11.31.tar.gz
+ set +x

$ tar -xzvf replace-2.24-src-11.31.tar.gz | head -n1
replace-2.24/

$ rg --after-context=6 're-distributable' replace-2.24/HPUX.Install
51:* This software is freely modifiable and re-distributable, providing the
52-  original unmodified text of the README is supplied with any re-distribution.
53-  I'd be delighted to receive any feedback about bug fixes, compilation on
54-  other platforms or enhancement requests. Send them to the e-mail address
55-  replace@richardlloyd.org.uk and help stamp out sed now - you know it makes
56-  sense !
57-

$ head -n12 replace-2.24/FEATURES
Here is a feature comparison list between the four major UNIX string
replacement programs that have source code available for them:

MySQL:    http://dev.mysql.com/doc/mysql/en/replace_utility.html
sed:      ftp://ftp.gnu.org/pub/gnu/sed/
rpl:      http://www.laffeycomputer.com/rpl.html
replace:  http://replace.richardlloyd.org.uk/

Feature                                   MySQL   sed    rpl   replace
-----------------------------------------------------------------------
Freely modifiable/re-distributable         Yes    Yes    No      Yes
Verbose mode                               Yes    No     Yes     Yes
```

I think it's okay to not have this marked as unfree, but to comply with the available terms as close as possible, the README should be included in the final derivation output.
