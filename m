From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Mon, 03 Aug 2026 15:43:53 +0000
Message-ID: <548583.c5168575125@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5168575125
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reviewing further the bump while needed won't solve the issue. We will want to not remove the opencv override in mlt and instead add another to frei0r, something like this I believe to tie them together.
`(frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; })`

If you want to do that and test I don't see any reason not to merge.
