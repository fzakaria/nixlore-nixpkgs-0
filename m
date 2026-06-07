From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Sun, 07 Jun 2026 07:04:07 +0000
Message-ID: <526194.c4641729835@nixpkgs.nixlore.dev>
In-Reply-To: <526194@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#issuecomment-4641729835
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I like `withGui` best, using a default set by an inline `if..else`. It would make it clear what is happening without having to go look at upstream build process vs. `withGui ? null`, though the latter potentially allows upstream to change their build flags/processes without any work being created on our end.

Having to set both `withQt` and `withGtk` feels icky, if we go that direction I think it should definitely be `withX ? null`

Regarding appkit vs cocoa, upstreams seems to refer to it as "AppKit", though our short description calls it "Cocoa". Probably should change the short description to be consistent with upstream.
