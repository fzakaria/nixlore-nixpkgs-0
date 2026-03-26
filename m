From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.42-51 -> 2.42-58, fix CVE-2026-4437
Date: Thu, 26 Mar 2026 16:58:57 +0000
Message-ID: <503779.r4015837330@nixpkgs.nixlore.dev>
In-Reply-To: <503779@nixpkgs.nixlore.dev>
References: <503779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503779#pullrequestreview-4015837330
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From the patch that fixes it:

### resolv: Count records correctly (CVE-2026-4437)
    
The answer section boundary was previously ignored, and the code in `getanswer_ptr` would iterate past the last resource record, but not beyond the end of the returned data.  This could lead to subsequent data being interpreted as answer records, thus violating the DNS specification.  Such resource records could be maliciously crafted and hidden from other tooling, but processed by the glibc stub resolver and acted upon by the application.  While we trust the data returned by the configured recursive resolvers, we should not trust its format and should validate it as required.  It is a security issue to incorrectly process the DNS protocol.

It's a [parser differential](https://about.gitlab.com/blog/how-to-exploit-parser-differentials/) attack.

I'll do a build.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
