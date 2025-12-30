From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.13-django-5.2.9
Date: Tue, 30 Dec 2025 13:06:09 +0000
Message-ID: <475149.c3699305703@nixpkgs.nixlore.dev>
In-Reply-To: <475149@nixpkgs.nixlore.dev>
References: <475149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475149#issuecomment-3699305703
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I locally disabled the installCheck phase of django_5_2 for now, I hope the tests will be made more robust by upstream in the future.

In the meantime, since `services.paperless` forces local building of the package when `PAPERLESS_OCR_LANGUAGE` is set, it might be nice to make disabling of the checks easier for users. Right now I used a global overlay with `pythonPackagesExtensions` because `paperless` itself sets `packageOverrides` on the python package set, which cannot be composed (#44426).
