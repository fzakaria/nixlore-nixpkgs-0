From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: fails processing mails
Date: Tue, 26 Aug 2025 14:19:17 +0000
Message-ID: <436513.c3224376517@nixpkgs.nixlore.dev>
In-Reply-To: <436513@nixpkgs.nixlore.dev>
References: <436513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436513#issuecomment-3224376517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the issue. Gotenberg cannot start chromium because @pkey syscalls are not allowed and because DynamicUser is being used we did not create a coredump. gotenberg logs that crash as a 503 which is a bit missleading. PR incoming. Thank you very much for this issue. I first thought this cannot be broken like this but it actually turns out it can. 🎉
