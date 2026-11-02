From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: disable tests for now
Date: Mon, 02 Nov 2026 12:55:53 +0000
Message-ID: <582069.c6577677924@nixpkgs.nixlore.dev>
In-Reply-To: <582069@nixpkgs.nixlore.dev>
References: <582069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582069#issuecomment-6577677924
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR was opened, [Paul Eggert himself](https://lists.iana.org/hyperkitty/list/tz@iana.org/thread/CBEK3HXYBOXGD34ZFDSF64QIDT7ZWGBB/) suggests using the release timestamp for testing when it comes to situations like this and no downstream changes have been made.

~~Seems a lot more future-proof if we just `checkFlags = [ "CHECK_NOW_TIMESTAMP=$$SOURCE_DATE_EPOCH" ];`. This would mitigate the current issue, have things "just work" when upstream updates without needing us to do anything, and will mitigate similar issues in the future. (I'm hoping that Ontario abolishes DST)~~

Edit: above won't work, made more comments on the original issue
