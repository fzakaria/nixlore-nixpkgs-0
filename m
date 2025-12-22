From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dockerTools:_preserve_xattrs_from_buildImage_ro?= =?utf-8?q?ot-layer_and_layeredIm=E2=80=A6?=
Date: Mon, 22 Dec 2025 09:54:16 +0000
Message-ID: <463986.c3681302551@nixpkgs.nixlore.dev>
In-Reply-To: <463986@nixpkgs.nixlore.dev>
References: <463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463986#issuecomment-3681302551
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be an explicit opt-in, because xattrs may not be supported in all build directories, leading to a serious build impurity when the image build script has optional xattrs support.

Scenario to illustrate:
1. image is built on host whose build dir has xattrs disabled
2. xattrs operation in build fails but build recovers from that
3. image without xattrs is written to substituter and/or deployed
4. you find out that it's broken and you're haunted by broken images that can inhabit the same store paths / realisations as the correct images

Mitigation: always fail the build if xattrs is required.

This moves the problem to: are xattrs required for a particular build?
Unfortunately, we can't just assume.
We'll have to add a parameter for this.
- When true, check that the build directory supports xattrs and fail if not supported
- When false, disable the inclusion of xattrs

As for a default value, we have a trade-off:
- No default; force everyone to make a decision. Too obnoxious.
- Enable xattrs by default: many systems do not support xattrs, and many images do not need it. This is only slightly better than the _no default_ scenario.
- Disable xattrs by default: some users may be surprised that xattrs are not included in the image.

Conclusion:
Make xattrs inclusion opt-in and test the build dir for xattrs support, so that a "graceful degradation" doesn't become a build impurity.

I'm sorry to burden you with this, but it is worth the trouble because this will save a bunch of headaches down the line.
