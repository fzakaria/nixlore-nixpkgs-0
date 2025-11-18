From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cowsay: cowthink prints speech bubbles instead of thought bubbles because argv[0] is not "cowthink"
Date: Tue, 18 Nov 2025 17:18:44 +0000
Message-ID: <462638.c3548736258@nixpkgs.nixlore.dev>
In-Reply-To: <462638@nixpkgs.nixlore.dev>
References: <462638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462638#issuecomment-3548736258
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we replace [if ($0 =~ /think/i) {](https://github.com/cowsay-org/cowsay/blob/6dccdc6a6588fa30ccd0aad6bac6987c57ee630a/bin/cowsay#L255) by
```
if ($0 =~ /think/i || $progname =~ /think/i) {
```
?
