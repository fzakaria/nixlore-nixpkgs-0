From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-authenticator: fails to launch with wayland, fails to fully launch with x11
Date: Sun, 14 Jun 2026 13:41:53 +0000
Message-ID: <501569.c4701927170@nixpkgs.nixlore.dev>
In-Reply-To: <501569@nixpkgs.nixlore.dev>
References: <501569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501569#issuecomment-4701927170
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the exact same issue. The fix is to disable WebKit compositing. 

Running the application with:
> WEBKIT_DISABLE_COMPOSITING_MODE=1 proton-authenticator

solves both problems and allows it to launch natively under Wayland (using `GDK_BACKEND=x11` alone just triggers the `Failed to create GBM buffer` error).

I think I'll prepare a corresponding PR with a fix.
