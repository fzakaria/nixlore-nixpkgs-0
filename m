From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressDrv: add an option to remove compressed sidecars if larger
Date: Tue, 17 Nov 2026 13:24:09 +0000
Message-ID: <553656.r5939267204@nixpkgs.nixlore.dev>
In-Reply-To: <553656@nixpkgs.nixlore.dev>
References: <553656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553656#pullrequestreview-5939267204
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @motiejus, looking at the numbers, I'm not sure any of this complexity pays for itself.

Measuring gitea's assets, only about 25 compressed files come out not smaller, all from originals under 240 bytes, about 4 KB in total. I didn't actually try this out, but with `nginx gzip + gzip_static`, removing them will likely make nginx compress those files on every request.

The existing `extraFindOperands = "-size +256c"` seems like it covers this case well. If so, I'd rather document that than add an option.

The actual implementation also suffers from doing an eval of filenames in shell context, and that too is another reason not to do this.
