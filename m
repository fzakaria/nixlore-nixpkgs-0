From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_4_3: drop
Date: Sun, 06 Dec 2026 19:45:16 +0000
Message-ID: <598416.c7463672209@nixpkgs.nixlore.dev>
In-Reply-To: <598416@nixpkgs.nixlore.dev>
References: <598416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598416#issuecomment-7463672209
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSSL 4.3 is supported upstream. As you can see the [recent releases include releases for both 4.3 and 4.4](https://www.libressl.org/releases.html). There are always two LibreSSL branches supported simultaneously upstream; they ship a new branch every half year, and those are supported for one year.

For the past years we packaged both supported versions. The updates come in pairs so for me it’s little additional burden to update two rather than one, the main friction is always getting the pull request landed, and then waiting for staging to be merged. Whether it’s one or two updates in the pull request doesn’t change that. The separate version also allows us to add a new version separately from switching to it as the new default. New versions haven’t caused problems for a long time now though.

Looking at #598096, that table looks incorrect. LibreSSL 4.3.5 is not outdated, it is the latest available version of the 4.3 branch. It also does have post-quantum support, MLKEM768_X25519 [was first introduced in 4.3.0](https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.3.0-relnotes.txt). I am very sure that it works because my own webservers depend on it.
