From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 18.6.4 -> 18.8.3
Date: Thu, 05 Feb 2026 23:46:53 +0000
Message-ID: <485732.c3857015652@nixpkgs.nixlore.dev>
In-Reply-To: <485732@nixpkgs.nixlore.dev>
References: <485732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485732#issuecomment-3857015652
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this part of the code base was already dropped for the 18.8 release we could just try to apply the patch that removes the feature.

The first part is not correct. `ee/frontend_islands/apps/visual_ci_editor` is still part of 18.8 and the `yarn.lock` is (even when removing all `devDependencies` massivly messed up, even for `ee/frontend_islands/duo_next`. I don't feel comfortable removing parts there, so I went for vendoring `yarn.lock` here until we have 18.9. The `yarn.lock` in `master` (new 18.9) looks much better at least, I'm not 100% sure that it'll work, but I think so.

THsi has the downside, that the update script doesn't output the correct yarn hash for `frontend_islands` as long as we're updating within 18.8. I think that's acceptable tho, and fixing that behavior in the update script is horrible.
