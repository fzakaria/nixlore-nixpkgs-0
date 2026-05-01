From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Fri, 01 May 2026 11:36:04 +0000
Message-ID: <514056.c4359098025@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#issuecomment-4359098025
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RSWilli Yeah, I would like to get rid of `gst-vaapi` as well. It's just that I'm not really keen on removing it right in this PR, since removing it from Qt 6 should be done with caution. I thought I could simply add either an evaluation or instantiation warning to `gst-vaapi` in the PR, but apparently it's impossible to actually add a warning without causing the CI checks to error out? I can't find any documentation regarding best practices on warnings.
My suspicion is that warnings are only supported for packages that have no downstream consumers inside Nixpkgs, which is not the case for `gst-vaapi`.

@leona-ya Yes, while we just did the update to 1.26.11 which contains a number of backported security fixes, there currently are a number of issues would are only fixed in 1.28.2 (i.e. we'd have to manually add patches from upstream to 1.26.11 otherwise).

I'm really looking for some feedback regarding the warning. Should I simply remove the warning? Use a different kind (warnOnInstantiate)? Try to simply outright remove `gst-vaapi`, potentially breaking Qt?
