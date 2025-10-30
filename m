From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: disable python on different cpu bits
Date: Thu, 30 Oct 2025 23:43:02 +0000
Message-ID: <451600.c3470724170@nixpkgs.nixlore.dev>
In-Reply-To: <451600@nixpkgs.nixlore.dev>
References: <451600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451600#issuecomment-3470724170
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure there would be a better way to actually make this work, but I don't understand the parts involved enough for that.

The real problem here is that a host platform package is being compiled against build platform Python headers. It happens to work when host and build have the same number of bits but could theoretically break in more subtle ways that aren't caught by compile time conditionals.
