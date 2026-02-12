From: "ZenithalHourlyRate" <ZenithalHourlyRate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mill: fails with Could not start dynamically linked executable
Date: Thu, 12 Feb 2026 07:04:06 +0000
Message-ID: <489671.c3889036846@nixpkgs.nixlore.dev>
In-Reply-To: <489671@nixpkgs.nixlore.dev>
References: <489671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489671#issuecomment-3889036846
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I've been away from nixpkgs and scala for a while...I'll try to debug.

Seems to be caused by https://github.com/com-lihaoyi/mill/pull/6005 (landed in 1.1.0, after 1.0.6) and a `mill-jvm-version: system` can restore back to behavior as in 1.0.6?

Changelog for 1.1.0

> Mill no longer uses system java unless explicitly specified, instead using latest LTS Java version unless explicitly overridden with system (https://github.com/com-lihaoyi/mill/pull/6005). This is intended to improve the reproduce-ability of Mill projects built across different environments.

> Mill instead uses a fixed default version zulu:21 when no mill-jvm-version is specified. Please set an explicit //| mill-jvm-version: in your build header to specify the version you need, or revert to the old default of using the environmental java installation via //| mill-jvm-version: system

A fix for it might be beyond the capability of package manager (i.e. violating its original intention) as this is the intended behavior in new version.
