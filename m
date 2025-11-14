From: "ayushthoren" <ayushthoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.proton-core: `test_api.py` failed when building package
Date: Fri, 14 Nov 2025 09:20:44 +0000
Message-ID: <461480.c3531752919@nixpkgs.nixlore.dev>
In-Reply-To: <461480@nixpkgs.nixlore.dev>
References: <461480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461480#issuecomment-3531752919
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this issue is caused by proton-core attempting to call `bcrypt.hashpw()` with a password longer than 72 bytes in one of its tests. I opened up a [PR upstream](https://github.com/ProtonVPN/python-proton-core/pull/10) with a patch, but until that gets merged, a separate patch may be needed here to resolve the issue temporarily.
