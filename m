From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.8.1 -> 1.9.2
Date: Sun, 21 Sep 2025 00:15:26 +0000
Message-ID: <443695.c3315385305@nixpkgs.nixlore.dev>
In-Reply-To: <443695@nixpkgs.nixlore.dev>
References: <443695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443695#issuecomment-3315385305
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further testing and building the package locally on my Macs with the sandbox enabled, I can confirm it builds successfully when using the following expression:
`doCheck = !stdenv.isDarwin;`

I've also tested the core functionality, including backup and restore to S3, and it works as expected without any issues.

This confirms that the problem is specifically related to the test environment under the Darwin sandbox. I'm open to suggestions from the community on how to properly fix this `panic: open /etc/protocols: operation not permitted` error. Any help or pointers would be greatly appreciated.

`__darwinAllowLocalNetworking = true;` did not work.
