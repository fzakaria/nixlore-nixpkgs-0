From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter{,338,332,329}: `flutter create ...` uses severely outdated Gradle Wrapper
Date: Thu, 09 Apr 2026 18:28:15 +0000
Message-ID: <507712.c4216527014@nixpkgs.nixlore.dev>
In-Reply-To: <507712@nixpkgs.nixlore.dev>
References: <507712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507712#issuecomment-4216527014
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on the results of the flutter precache run, the files in this directory are identical except for the ones that were deleted. flutter precache: [kyehn/flutter@`test1`/bin/cache/artifacts/gradle_wrapper](https://github.com/kyehn/flutter/tree/test1/bin/cache/artifacts/gradle_wrapper?rgh-link-date=2026-04-08T10%3A22%3A01.000Z) nixpkgs: [kyehn/flutter@`test2`/bin/cache/artifacts/gradle_wrapper](https://github.com/kyehn/flutter/tree/test2/bin/cache/artifacts/gradle_wrapper?rgh-link-date=2026-04-08T10%3A22%3A01.000Z)

Yes, my bad! I took a look at the source code of `flutter_tools` to see how they are handling this and, in fact, they are simply removing those 2 files.

https://github.com/flutter/flutter/blob/81c87ea165df95681eb3a07e1f442983bf0e0e17/packages/flutter_tools/lib/src/flutter_cache.dart#L562-L563
