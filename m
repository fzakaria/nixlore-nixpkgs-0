From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Tue, 19 May 2026 06:33:01 +0000
Message-ID: <515997.c4485033851@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4485033851
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed the second patch Claude wrote, and I believe it makes sense, the trail goes like this:
 
1. https://github.com/qt/qtwebengine/commit/8e63e51ecc missed `-isysroot ` which is coming from Chromium's build system on macOS;
2. Its parent commit https://github.com/qt/qtwebengine/commit/8e63e51ecc updated qtwebengine's Chromium to https://github.com/qt/qtwebengine-chromium/commit/5e66dae8
3. https://github.com/qt/qtwebengine-chromium/commit/5e66dae8 contains the infrastructure for the `lflags_remove` argument used in 1.

I sent an email to my reviewer on Qt's Gerrit instance last night and my hope to hear from upstream anytime soon are diminishing.

I think this PR is sound, and the second patch should also be taken by upstream.
