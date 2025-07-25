From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rabbitmq-server
Date: Fri, 25 Jul 2025 11:42:38 +0000
Message-ID: <427232.c3117480805@nixpkgs.nixlore.dev>
In-Reply-To: <427232@nixpkgs.nixlore.dev>
References: <427232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427232#issuecomment-3117480805
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems `patchShebangs` is messing with the end of the file (replacing `00 00 00` with `0a`), and it didn't use to do that before.

Looks like this is the issue that https://github.com/NixOS/nixpkgs/pull/423137 is supposed to fix.

https://nixpk.gs/pr-tracker.html?pr=423137
