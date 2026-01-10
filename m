From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift 5.10
Date: Sat, 10 Jan 2026 16:57:20 +0000
Message-ID: <462451.c3733220416@nixpkgs.nixlore.dev>
In-Reply-To: <462451@nixpkgs.nixlore.dev>
References: <462451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462451#issuecomment-3733220416
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it is worth linking upstream gcc15 issues.
This build failure started ~1 month before `staging` with gcc15 got to `master` (#471587) and was from `staging` before that one (#457894).
gcc15 related problems seem to be limited to missing headers, most of which are covered by #468796. The other few should come up only if build can get further past this error.

For this error, somebody who understands `swift`/`cc-wrapper` things would need to look at #445095, as revert of those 2 commits seems to fix it.
