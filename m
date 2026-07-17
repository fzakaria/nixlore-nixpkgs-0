From: "encode42" <encode42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: fix build
Date: Fri, 17 Jul 2026 21:46:04 +0000
Message-ID: <542808.c5007750944@nixpkgs.nixlore.dev>
In-Reply-To: <542808@nixpkgs.nixlore.dev>
References: <542808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542808#issuecomment-5007750944
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> symlinkJoin does not run the regular phases here, so preFixup doesn't run. The build will then turn green, but it will remain unwrapped. On release-26.05, the working wrapper would be replaced.

That's fun, this behavior doesn't seem to be documented at all. Had to dive into the source to confirm.

I'll revert this idea and switch this over to @Hythera's idea, as it appears to work just fine. Unfortunate that we still have to manually execute these hooks, but it is what it is.
